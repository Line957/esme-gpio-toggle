# Makefile pour esme-gpio-toggle

TARGET = esme-gpio-toggle
SRC    = esme-gpio-toggle.c
SCRIPT = esme-gpio26-toggle
INSTALL_DIR ?= ./.install

CFLAGS += $(shell pkg-config --cflags libgpiod)
LDLIBS += $(shell pkg-config --libs libgpiod)

# Cible par défaut
all: $(TARGET)

# Compilation implicite
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC) $(LDLIBS)

# Installation : binaire + script init
install: $(TARGET) $(SCRIPT)
	mkdir -p $(INSTALL_DIR)/usr/bin
	mkdir -p $(INSTALL_DIR)/etc/init.d
	cp $(TARGET) $(INSTALL_DIR)/usr/bin/$(TARGET)
	cp $(SCRIPT) $(INSTALL_DIR)/etc/init.d/$(SCRIPT)
	chmod 0755 $(INSTALL_DIR)/etc/init.d/$(SCRIPT)

# Nettoyage
clean:
	rm -f $(TARGET) *.o
