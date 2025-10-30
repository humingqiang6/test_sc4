import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Intenta conectar el dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible para conexión, `false` en caso contrario
    func isAvailable() -> Bool
}

// Ejemplo de implementación del protocolo
class BluetoothDevice: ConnectableDevice {
    let name: String
    var isConnected: Bool = false
    private var available: Bool = true
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        if isAvailable() && !isConnected {
            isConnected = true
            print("Conectado al dispositivo: \(name)")
            return true
        }
        return false
    }
    
    func disconnect() -> Bool {
        if isConnected {
            isConnected = false
            print("Desconectado del dispositivo: \(name)")
            return true
        }
        return false
    }
    
    func isAvailable() -> Bool {
        return available
    }
    
    func setAvailability(_ available: Bool) {
        self.available = available
    }
}