extends Node

signal power_updated

var power: int = 0

@rpc("authority", "call_local", "reliable")
func sync_power(new_power: int):
    power = new_power
    power_updated.emit()

func add_power(amount: int):
    if not multiplayer.is_server():
        return

    if amount <=0:
        return
        
    sync_power.rpc(power + amount)


func consume_power(amount: int) -> bool:
    if not multiplayer.is_server():
        return false

    if amount < 0 or power < amount:
        return false

    sync_power.rpc(power - amount)
    return true