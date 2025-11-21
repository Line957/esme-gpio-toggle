# Makefile pour esme-gpio-toggle

TARGET       = esme-gpio-toggle
SRC          = esme-gpio-toggle.c
SCRIPT       = esme-gpio-toggle
INSTALL_DIR ?= ./.install

# Le compilateur et les flags sont injectés par Yocto
CC      ?= $(CC)
CFLAGS  ?= $(CFLAGS)
LDFLAGS ?= $(LDFLAGS)

# Ajout des flags pkg-config pour libgpiod
CFLAGS  += $(shell pkg-config --cflags libgpiod)
LDLIBS  += $(shell pkg-config --libs libgpiod)

# Cible par défaut
all: $(TARGET)

# Compilation explicite avec injection des LDFLAGS
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET) $(LDFLAGS) $(LDLIBS)

# Installation : binaire + script init
install: $(TARGET) $(SCRIPT)
	install -d $(INSTALL_DIR)/usr/bin
	install -d $(INSTALL_DIR)/etc/init.d
	install -m 0755 $(TARGET) $(INSTALL_DIR)/usr/bin/$(TARGET)
	install -m 0755 $(SCRIPT) $(INSTALL_DIR)/etc/init.d/$(SCRIPT)

# Nettoyage
clean:
	rm -f $(TARGET) *.o


