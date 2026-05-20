object neo {
  method esElElegido() {
    return true
  }

  var energia = 100
  
  method vitalidad() {
      return energia * 0.1
  }

  method saltar() {
    energia = energia / 2 //energia /= 2 (otra forma de hacerlo)
  }
}

object morfeo {
  method esElElegido() {
    false 
  }

  var vitalidad = 8
  
  var estaCansado = false

  method saltar() {
    estaCansado = !estaCansado
    vitalidad = vitalidad - 1
  }
}

object trinity {
  method esElElegido() {
    false
  }

  const vitalidad = 0

  method saltar() {}
}

object nave {
  const pasajeros = [neo, morfeo, trinity]

  method subirA(pasajero) {
    pasajeros.add(pasajero)
  }

  method bajarA(pasajero) {
    pasajeros.remove(pasajero)
  }

  method cantidadPasajeros() {
    return pasajeros.size()
  }

  method mayorVitalidad() {
    return pasajeros.max({pasajero => pasajero.vitalidad()})
  }

  method estaEquilibrado() {
    return pasajeros.all({p => p.vitalidad() >= self.mayorVitalidad().vitalidad() / 2})
  }

  method estaElElegido() {
    return pasajeros.any({p => p.esElElegido()})
  }

  method naveChoca() {
    pasajeros.forEach({p => p.saltar()})
    pasajeros.forEach({p => self.bajarA(p)})
  }

  method losQueNoSonElegidos() {
    return pasajeros.filter({p => !p.esElElegido()})
  }

  method naveAcelera() {
    self.losQueNoSonElegidos().forEach({p => p.saltar()})
  }
}