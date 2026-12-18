#!/bin/bash
# Skript lahendab ruutvõrrandi Ax^2 + Bx + C = 0.

# Kontrollime argumentide arvu.
if [ "$#" -ne 3 ]
then
    echo "Kasutamine: $0 A B C"
    exit 1
fi

A=$1
B=$2
C=$3

# Kontrollime, et A ei oleks null.
if [ "$(echo "$A == 0" | bc -l)" -eq 1 ]
then
    echo "Viga: A ei tohi olla 0."
    exit 1
fi

# Arvutame diskriminandi.
D=$(echo "$B * $B - 4 * $A * $C" | bc -l)

# Kontrollime diskriminandi väärtust.
if [ "$(echo "$D < 0" | bc -l)" -eq 1 ]
then
    echo "Reaalarvulisi lahendeid ei ole."
elif [ "$(echo "$D == 0" | bc -l)" -eq 1 ]
then
    # Üks lahend.
    X=$(echo "scale=10; -$B / (2 * $A)" | bc -l)
    printf "Üks lahend: %.5f\n" "$X"
else
    # Kaks lahendit.
    X1=$(echo "scale=10; (-$B + sqrt($D)) / (2 * $A)" | bc -l)
    X2=$(echo "scale=10; (-$B - sqrt($D)) / (2 * $A)" | bc -l)

    printf "Esimene lahend: %.5f\n" "$X1"
    printf "Teine lahend: %.5f\n" "$X2"
fi
