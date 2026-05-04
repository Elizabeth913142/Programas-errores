import math

def calcular_errores(valor_real, valor_aproximado):
    error_absoluto = abs(valor_real - valor_aproximado)
    error_relativo = error_absoluto / abs(valor_real) if valor_real != 0 else None
    return error_absoluto, error_relativo

def contar_cifras_significativas(numero):
    num_str = format(numero, '.15g')
    if num_str[0] == '-':
        num_str = num_str[1:]
    if '.' in num_str:
        num_str = num_str.replace('.', '')
        num_str = num_str.lstrip('0')
        return len(num_str)
    else:
        num_str = num_str.rstrip('0').lstrip('0')
        return len(num_str)

def propagacion_suma(error1, error2):
    return error1 + error2

def propagacion_multiplicacion(valor1, valor2, error1, error2):
    error_relativo = (error1 / valor1) + (error2 / valor2)
    resultado = valor1 * valor2
    error_absoluto = resultado * error_relativo
    return resultado, error_absoluto

if __name__ == "__main__":
    real = 10.0
    aprox = 9.8
    ea, er = calcular_errores(real, aprox)
    print("Error absoluto:", ea)
    print("Error relativo:", er)

    numero = 0.004560
    print("Cifras significativas:", contar_cifras_significativas(numero))

    r, err = propagacion_multiplicacion(5, 2, 0.1, 0.05)
    print("Resultado multiplicación:", r)
    print("Error absoluto:", err)
