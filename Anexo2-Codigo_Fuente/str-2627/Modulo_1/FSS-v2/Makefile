#-----------------------------------------------------------------------------
#                               EXAMPLES  Makefile
#-----------------------------------------------------------------------------

# the Main program
MAIN = main

# Directories
SRC_DIRS = -Isrc -Isrc/tasks -Isrc/protected -Ilib -Itest -Itests
OBJ_DIR  = obj

# the gnatmake
GNATMAKE = sparc-ork-gnatmake

# the size binutil
SIZE = sparc-ork-size

# the nm binutil
NM = sparc-ork-nm

# Gnat1 compilation flags
GF = -g
# Do not use optimization for debugging
#GF = -O2

# Gnatbind flags
BF =

# Gnatlink flags
LF = -k -specs ork_specs -mcpu=cypress
# Use the following to obtain a diagnostic link file
LF_LINK_FILE = -Xlinker -Map -Xlinker $(MAIN).map

#-----------------------------------------------------------------------------
# Main rule

all : src/$(MAIN).adb
	$(GNATMAKE) $(SRC_DIRS) $(MAIN) -cargs $(GF) -bargs $(BF) -largs $(LF) $(LF_LINK_FILE)
	$(NM) $(MAIN) > $(MAIN).nm
	$(SIZE) $(MAIN)

clean : force
	@/bin/rm -f $(OBJ_DIR)/*.o $(OBJ_DIR)/*.ali *.o *.nm *.ali b~*.* *.s *~ $(MAIN) *.map

force :