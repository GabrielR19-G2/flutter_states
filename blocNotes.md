# Se puede tener 1 bloc para ma
## muchos bloc dentro de una misma app (user, productos, carritos) y se pueden relacionar entre si


## user_bloc.dart
tiene la info del estado actual y procesa los eventos



## user_event.dart
Eventos -> acciones que se disparan, reciben en bloc y cambia el state



## user_state.dart
Estado de la app (usuario logeado, monto carrito compra...)
Sabe como se encuentra el estado de la aplicacion


