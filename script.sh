#!/bin/bash
clear
echo "Bienvenido!"
menu_principal() {
    echo "1)Opción 1. Ingresar Usuario y Contraseña"
    echo "2)Opción 2. Ingresar al sistema."
    echo "3)Salir del Sistema."
    read -p "Ingrese la opción deseada: " opcion
    case $opcion in
        1) 
            opcion_1
            ;;
        2) 
            opcion_dos
            ;;
        3) 
            echo "Hasta luego..."
            exit 
            ;;
        *) 
            echo "No es una opción válida."
            menu_principal
            ;;
    esac
}
opcion_1(){
    clear
    if [ ! -f "usuarios.txt" ]; then
    # Si el archivo no existe, crearlo
    touch "usuarios.txt"
    fi
    read -p "Ingrese el nombre de usuario: " usuario
    if grep -q "^$usuario:" usuarios.txt; then
        echo "El usuario ya existe."
        echo "Seras enviado al menu principal."
        menu_principal
    else
        read -p "Ingrese la contraseña: " contrasena
        echo "$usuario:$contrasena" >> usuarios.txt
        echo "Usuario registrado exitosamente."
        menu_principal
    fi
}
opcion_dos() {
    clear
    if [ ! -f "ultimos_ingresos.txt" ]; then
        touch "ultimos_ingresos.txt"
    fi

    # Pedir nombre de usuario y contraseña
    read -p "Ingrese el nombre de usuario: " usuario
    read -p "Ingrese la contraseña: " contrasena

    # Verificar si el usuario está registrado
    if grep -q "^$usuario:$contrasena$" usuarios.txt; then
    # Obtener la última fecha de ingreso del usuario
        fecha_ultimo_ingreso=$(grep "^$usuario:" ultimos_ingresos.txt | tail -1 | cut -d':' -f2)

        # Mostrar mensaje de bienvenida y fecha del último ingreso
        echo "Bienvenido $usuario."
        if [ -n "$fecha_ultimo_ingreso" ]; then
            echo "Usted ingresó por última vez el $fecha_ultimo_ingreso"
        else
            echo "Es su primer ingreso al sistema."
        fi

        # Actualizar el archivo de últimos ingresos
        fecha_actual=$(date +%d/%m/%Y)
        echo "$usuario:$fecha_actual" >> ultimos_ingresos.txt

        while true; do
        echo "1) Cambiar Contraseña."
        echo "2) Escoger una letra."
        echo "3) Buscar palabras en el diccionario que comiencen con la letra escogida."
        echo "4) Contar las palabras de la Opción 3."
        echo "5) Guardar las palabras en un archivo.txt, en conjunto con la fecha y hora de realizado el informe."
        echo "6) Volver al Menú Principal."
        read -p "Ingrese la opción deseada: " opcion
        case $opcion in
            1) 
                clear
                read -p "Ingrese la nueva contraseña: " nueva_contrasena
                sed -i "s/^$usuario:$contrasena$/$usuario:$nueva_contrasena/" usuarios.txt
                echo "Contraseña cambiada exitosamente."
                ;;
            2) 
                clear
                read -p "Ingrese una letra: " letra
                letra_elegida=${letra}
                echo "Letra elegida: $letra_elegida."
                ;;
            3)
                clear
                if [ -z "$letra_elegida" ]; then
                    echo "Como no a establecido ninguna letra en al opcion 2, usaremos la letra a"
                    letra_elegida="a"
                fi
                palabras=$(grep "^$letra_elegida" diccionario.txt)
                ;;
            4)
                if [ -z "$palabras" ]; then
                    echo "Primero debes buscar palabras en el diccionario (opción 3)."
                else
                    cantidad=$(echo "$palabras" | wc -w)
                    echo "Cantidad de palabras que comienzan con la letra $letra_elegida: $cantidad"
                fi
                ;;
            5)
                if [ -z "$palabras" ]; then
                    echo "Primero debes buscar palabras en el diccionario (opción 3)."
                else
                    fecha=$(date +"%Y-%m-%d_%H-%M-%S")
                    archivo="informe_$fecha.txt"
                    echo "Guardando informe en el archivo $archivo..."
                    echo "Palabras que comienzan con la letra $letra_elegida:" > "$archivo"
                    echo "$palabras" >> "$archivo"
                    echo "Informe guardado exitosamente."
                fi
                ;;

            6) 
                menu_principal 
                ;;
            *) 
                echo "No es una opción válida"
                ;;
        esac
        done
    else
        echo "Usuario o contraseña incorrectos."
        menu_principal
    fi
}
menu_principal