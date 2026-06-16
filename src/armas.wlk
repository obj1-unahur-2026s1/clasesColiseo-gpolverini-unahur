// Espadas, Hachas, Dagas
class ArmaDeFilo {
    const longitud
    const filo

    // Valida que el filo esté entre 0 y 1 al crear el arma
    method initialize() {
        if (filo < 0 || filo > 1) {
            self.error("El filo debe estar entre 0 y 1")
        }
    }

    // Poder de ataque = filo * longitud
    method poderDeAtaque() = filo * longitud
}

class Espada inherits ArmaDeFilo {}

class Hacha inherits ArmaDeFilo {}

class Daga inherits ArmaDeFilo {}

// Mazas y Martillos
class ArmaContundente {
    const peso

    // Poder de ataque = peso del arma
    method poderDeAtaque() = peso
}

class Maza inherits ArmaContundente {}

class Martillo inherits ArmaContundente {}

// Armaduras
class Armadura {
    method puntosDeDefensa(gladiador)
}

// Casco: aporta 10 puntos de defensa
object casco inherits Armadura {
    override method puntosDeDefensa(gladiador) = 10
}

// Escudo: aporta 5 + 10% de la destreza del gladiador
object escudo inherits Armadura {
    override method puntosDeDefensa(gladiador) = 5 + gladiador.destreza() * 0.10
}