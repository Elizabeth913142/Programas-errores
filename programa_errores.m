% Archivo principal MATLAB

% Ejemplo de uso
[ea, er] = calcular_errores(10, 9.8);
disp(['Error absoluto: ', num2str(ea)]);
disp(['Error relativo: ', num2str(er)]);

disp(['Cifras significativas: ', num2str(cifras_significativas(0.004560))]);

[r, err] = propagacion_multiplicacion(5, 2, 0.1, 0.05);
disp(['Resultado multiplicación: ', num2str(r)]);
disp(['Error absoluto: ', num2str(err)]);

% Funciones
function [error_abs, error_rel] = calcular_errores(valor_real, valor_aprox)
    error_abs = abs(valor_real - valor_aprox);
    if valor_real ~= 0
        error_rel = error_abs / abs(valor_real);
    else
        error_rel = NaN;
    end
end

function n = cifras_significativas(num)
    str = num2str(num, '%.15g');
    if str(1) == '-'
        str = str(2:end);
    end
    if contains(str, '.')
        str = strrep(str, '.', '');
        str = regexprep(str, '^0+', '');
    else
        str = regexprep(str, '0+$', '');
        str = regexprep(str, '^0+', '');
    end
    n = length(str);
end

function error_total = propagacion_suma(e1, e2)
    error_total = e1 + e2;
end

function [resultado, error_abs] = propagacion_multiplicacion(v1, v2, e1, e2)
    resultado = v1 * v2;
    error_rel = (e1 / v1) + (e2 / v2);
    error_abs = resultado * error_rel;
end
