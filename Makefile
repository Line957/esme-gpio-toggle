# Makefile pour esme-gpio-toggle

TARGET = esme-gpio-toggle
SRC    = esme-gpio-toggle.c
INSTALL_DIR ?= ./.install/usr/bin

CFLAGS += $(shell pkg-config --cflags libgpiod)
LDLIBS += $(shell pkg-config --libs libgpiod)

# Cible par défaut
all: $(TARGET)

# Règle implicite : $(TARGET) est construit à partir de $(SRC)
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC) $(LDLIBS)

# Installation
install: $(TARGET)
	mkdir -p $(INSTALL_DIR)
	cp $(TARGET) $(INSTALL_DIR)/$(TARGET)

# Nettoyage
clean:
	rm -f $(TARGET) *.o
