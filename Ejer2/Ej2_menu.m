% Ej2_menu.m - Menú para ejecutar los incisos de Ejercicio 2

clc;

while true
    fprintf('\n=== Menú de incisos - Ejercicio 2 ===\n');
    fprintf('1. Ejecutar Ej2_1.m\n');
    fprintf('2. Ejecutar Ej2_2.m\n');
    fprintf('3. Ejecutar Ej2_3.m\n');
    fprintf('4. Ejecutar Ej2_4.m\n');
    fprintf('5. Ejecutar Ej2_5.m\n');
    fprintf('6. Salir\n');
    fprintf('=====================================\n');

    opcion = input('Seleccione un inciso: ', 's');

    switch opcion
        case '1'
            fprintf('Ejecutando Ej2_1.m...\n');
            run('Ej2_1.m');
        case '2'
            fprintf('Ejecutando Ej2_2.m...\n');
            run('Ej2_2.m');
        case '3'
            fprintf('Ejecutando Ej2_3.m...\n');
            run('Ej2_3.m');
        case '4'
            fprintf('Ejecutando Ej2_4.m...\n');
            run('Ej2_4.m');
        case '5'
            fprintf('Ejecutando Ej2_5.m...\n');
            run('Ej2_5.m');
        case '6'
            fprintf('Saliendo del menú de Ejercicio 2...\n');
            break;
        otherwise
            fprintf('Opción no válida. Intente nuevamente.\n');
    end
end


