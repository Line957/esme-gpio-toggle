#include <gpiod.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define DEFAULT_GPIO 26
#define CONSUMER "esme-gpio-toggle"

int main(int argc, char *argv[]) {
    int gpio = DEFAULT_GPIO;

    // Parsing des arguments
    if (argc == 3 && strcmp(argv[1], "--gpio") == 0) {
        gpio = atoi(argv[2]);
    }

    printf("Utilisation de la GPIO %d\n", gpio);

    // Ouverture du chip GPIO (souvent /dev/gpiochip0)
    struct gpiod_chip *chip = gpiod_chip_open("/dev/gpiochip0");
    if (!chip) {
        perror("Impossible d'ouvrir /dev/gpiochip0");
        return 1;
    }

    // Récupération de la ligne GPIO
    struct gpiod_line *line = gpiod_chip_get_line(chip, gpio);
    if (!line) {
        perror("Impossible d'obtenir la ligne GPIO");
        gpiod_chip_close(chip);
        return 1;
    }

    // Demande de contrôle en sortie
    if (gpiod_line_request_output(line, CONSUMER, 0) < 0) {
        perror("Impossible de configurer la GPIO en sortie");
        gpiod_chip_close(chip);
        return 1;
    }

    // Boucle infinie : toggle toutes les secondes
    int value = 0;
    while (1) {
        value = !value; // inverse la valeur
        if (gpiod_line_set_value(line, value) < 0) {
            perror("Erreur lors de l'écriture sur la GPIO");
            break;
        }
        printf("GPIO %d -> %d\n", gpio, value);
        sleep(1);
    }

    // Libération (jamais atteinte ici, mais bonne pratique)
    gpiod_line_release(line);
    gpiod_chip_close(chip);

    return 0;
}
