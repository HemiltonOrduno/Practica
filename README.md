## Reporte de ventas
Se creo la tabla dinamica que se pidio de reporte de ventas en base a el archivo de excel compartido
Esta aplicacion web corre en el framework de django y cuenta con las funciones pedidas


## Requisitos previos
- python 3.12
- Mysql-XAMPP 


## Correr el proyecto
Para correr el proyecto se pasara la carpeta .zip en donde estan todos los archivos
Se tiene que crear un entorno virtual y activarlo con los comandos
-python -m venv venv
-venv\Scripts\activate

Se instalan las dependencias
pip install -r requirements.txt

Este punto es importante, se tiene que cambiar el usuario y la contraseña a como
se tenga configurado localmente

Ruta del archivo a modificar:ventasmensuales/settings.py
Parte del codigo a modificar:
 DATABASES = {
       'default': {
           'ENGINE': 'django.db.backends.mysql',
           'NAME': 'ventas.db',
           'USER': 'root',
           'PASSWORD': '',
           'HOST': 'localhost',
           'PORT': '3306',
       }
   }


Se corre el servidor dentro del entorno virtual
python manage.py runserver

Se abre en el navegador

http://127.0.0.1:8000/ventas/

## PASO A PASO MAS ESPECIFICO ##
1. Crear la BD
Abrir el XAMPP y activar  APACHE Y MYSQL
En MYSQL dar click en admin que se encuentra a la derecha
Una vez estando en el DBMS crear una nueva BD y llamarla "ventas.db"
Darle click en importar
Pegar el script que se encuentra en la ubicacion cemenquin\db que se llama "ventas.db.sql"

Con eso la BD estaria lista

2. Configurar el entorno virtual
En la ruta cemenquin/web crear el entorno virtual con el comando python -m venv venv
Lo activamos con el comando venv\Scripts\activate
Instalamos las dependencias

pip install -r requirements.txt

3. Conectar BD
Este paso como ya se menciono arriba es importante
En esta ruta ventasmensuales/settings.py verificaremos que estos datos
coincidan con nuestra configuracion local 

DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.mysql',
        'NAME': 'ventas.db',
        'USER': 'root',
        'PASSWORD': '',
        'HOST': 'localhost',
        'PORT': '3306',
    }
}

4. Corremos el servidor

En la carpeta donde instalamos todo corremos el servidor e ingresamos a la URL
python manage.py runserver
http://127.0.0.1:8000/ventas/



###### NOTAS ######

El programa se hizo o se le incluyo unicamente lo pedido
Por desicion propia decidi no meterle estilos si no que mostrar unicamente las funcionalidades 
que se pidieron
Considere la opcion de agregar un formulario para agregar una venta pero considere que el 
funcionamiento del sistema era bajar reportes de ventas y despues ese reporte correrlo en el sistema
hubiera agregado esa parte si hubiera sido un sistema mas completo en el que se registraban las ventas
de los productos, de igual manera hubiera tenido que crear una BD mas compleja donde necesitaria mas entidades
y mas tiempo. La parte de las columnas dinamicas no la entendi muy bien asi que opte por darle un acomodo
de A-Z o Z-A unicamente


