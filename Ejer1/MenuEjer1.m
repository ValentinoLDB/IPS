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
            try
                run('Ej1_1.m');
            catch
                fprintf('Error: No se pudo ejecutar Ej1_1.m. Verifique el archivo.\n');
            end
        case '2'
            fprintf('Ejecutando Ej1_2.m...\n');
            try
                run('Ej1_2.m');
            catch
                fprintf('Error: No se pudo ejecutar Ej1_2.m. Verifique el archivo.\n');
            end
        case '3'
            fprintf('Ejecutando Ej1_3.m...\n');
            try
                run('Ej1_3.m');
            catch
                fprintf('Error: No se pudo ejecutar Ej1_3.m. Verifique el archivo.\n');
            end
        case '4'
            fprintf('Ejecutando Ej1_4.m...\n');
            try
                run('Ej1_4.m');
            catch
                fprintf('Error: No se pudo ejecutar Ej1_4.m. Verifique el archivo.\n');
            end
        case '5'
            fprintf('Ejecutando Ej1_5.m...\n');
            try
                run('Ej1_5.m');
            catch
                fprintf('Error: No se pudo ejecutar Ej1_5.m. Verifique el archivo.\n');
            end
        case '6'
            fprintf('Saliendo del menú de Ejercicio 1...\n');
            break;
        otherwise
            fprintf('Opción no válida. Intente nuevamente.\n');
    end
end

