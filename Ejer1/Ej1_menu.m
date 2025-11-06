% Ej1_menu.m - Menú para ejecutar los incisos de Ejercicio 1

clc;

while true
    fprintf('\n=== Menú de incisos - Ejercicio 1 ===\n');
    fprintf('1. Ejecutar Ej1_1.m\n');
    fprintf('2. Ejecutar Ej1_2.m\n');
    fprintf('3. Ejecutar Ej1_3.m\n');
    fprintf('4. Ejecutar Ej1_4.m\n');
    fprintf('5. Ejecutar Ej1_5.m\n');
    fprintf('6. Salir\n');
    fprintf('=====================================\n');

    opcion = input('Seleccione un inciso: ', 's');

    switch opcion
        case '1'
            fprintf('Ejecutando Ej1_1.m...\n');
            run('Ej1_1.m');
        case '2'
            fprintf('Ejecutando Ej1_2.m...\n');
            run('Ej1_2.m');
        case '3'
            fprintf('Ejecutando Ej1_3.m...\n');
            run('Ej1_3.m');
        case '4'
            fprintf('Ejecutando Ej1_4.m...\n');
            run('Ej1_4.m');
        case '5'
            fprintf('Ejecutando Ej1_5.m...\n');
            run('Ej1_5.m');
        case '6'
            fprintf('Saliendo del menú de Ejercicio 1...\n');
            break;
        otherwise
            fprintf('Opción no válida. Intente nuevamente.\n');
    end
end

