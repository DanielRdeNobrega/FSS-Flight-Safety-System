#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <signal.h>
#include <pthread.h>
#include <semaphore.h>
#include <time.h>
#include <wiringPi.h>

#include "devices.h"

#define NUM_THREADS 3

// semaphore for critical region (salida por pantalla y actuadores)
sem_t sem_A;

static volatile sig_atomic_t fin = 0;   // se pone a 1 con Ctrl+C
static int periodo_ms = 500;            // ./threads 1000 | 500 | 200 | 50

static void parar (int sig) { (void) sig; fin = 1; }

// Espera hasta la siguiente activacion (instante absoluto, sin deriva)
static void esperar_periodo (struct timespec *sig)
{
    struct timespec ahora;

    sig->tv_nsec += (long) (periodo_ms % 1000) * 1000000L;
    sig->tv_sec  += periodo_ms / 1000;
    if (sig->tv_nsec >= 1000000000L) {
        sig->tv_nsec -= 1000000000L;
        sig->tv_sec++;
    }

    // Si ya se ha pasado el plazo, se vuelve a contar desde ahora
    clock_gettime (CLOCK_MONOTONIC, &ahora);
    if (ahora.tv_sec > sig->tv_sec ||
        (ahora.tv_sec == sig->tv_sec && ahora.tv_nsec > sig->tv_nsec)) {
        *sig = ahora;
        return;
    }
    clock_nanosleep (CLOCK_MONOTONIC, TIMER_ABSTIME, sig, NULL);
}

// thread1: led rojo si el canal analogico 3 es mayor que 600
void *t1 (void *arg)
{
    struct timespec sig;
    (void) arg;
    clock_gettime (CLOCK_MONOTONIC, &sig);

    while (!fin) {
        int valor = read_single_ADC_sensor (3);

        sem_wait (&sem_A);
        set_led_1 (valor > 600);
        printf ("[t1] canal 3 = %d\n", valor);
        sem_post (&sem_A);

        esperar_periodo (&sig);
    }
    pthread_exit (NULL);
}

// thread2: led amarillo si la distancia es menor que 6 cm
void *t2 (void *arg)
{
    struct timespec sig;
    (void) arg;
    clock_gettime (CLOCK_MONOTONIC, &sig);

    while (!fin) {
        float dist = getDistance ();    // fuera del semaforo: puede tardar

        sem_wait (&sem_A);
        set_led_2 (dist < 6);
        printf ("[t2] distancia = %.2f cm\n", dist);
        sem_post (&sem_A);

        esperar_periodo (&sig);
    }
    pthread_exit (NULL);
}

// thread3: servo a 90 si el infrarrojo detecta, a 0 si no
void *t3 (void *arg)
{
    struct timespec sig;
    int angulo_anterior = -1;
    (void) arg;
    clock_gettime (CLOCK_MONOTONIC, &sig);

    while (!fin) {
        int ir = read_infrared ();      // 0 = objeto detectado
        int angulo = (ir == 0) ? 90 : 0;

        sem_wait (&sem_A);
        printf ("[t3] infrarrojo = %d -> servo %d\n", ir, angulo);
        sem_post (&sem_A);

        if (angulo != angulo_anterior) {
            moveServo (angulo);         // bloquea 500 ms: fuera del semaforo
            angulo_anterior = angulo;
        }

        esperar_periodo (&sig);
    }
    pthread_exit (NULL);
}

int main (int argc, char *argv[])
{
    if (argc > 1) periodo_ms = atoi (argv[1]);
    if (periodo_ms <= 0) periodo_ms = 500;

    init_devices ();
    sem_init (&sem_A, 0, 1);            // init semaphore
    signal (SIGINT, parar);

    printf ("Periodo = %d ms (Ctrl+C para terminar)\n", periodo_ms);

    pthread_t thread [NUM_THREADS];

    pthread_create (&thread[0], NULL, t1, NULL);
    pthread_create (&thread[1], NULL, t2, NULL);
    pthread_create (&thread[2], NULL, t3, NULL);

    pthread_join (thread[0], NULL);
    pthread_join (thread[1], NULL);
    pthread_join (thread[2], NULL);

    sem_destroy (&sem_A);
    close_devices ();
    return 0;
}
