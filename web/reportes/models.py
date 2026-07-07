from django.db import models


class ReporteVentas (models.Model) :
    id = models.AutoField(primary_key=True)
    fecha = models.DateField()
    cliente = models.CharField(max_length=50)
    producto = models.CharField(max_length=50)
    cantidad = models.IntegerField()
    precio_unitario = models.DecimalField(max_digits=6, decimal_places=2)
    vendedor_nombre = models.CharField(max_length=50, db_column='vendedorNombre', blank=True, null=True)
    vendedor_apellido = models.CharField(max_length=50, db_column='vendedorApellido', blank=True, null=True)
    total_venta = models.DecimalField(max_digits=6, decimal_places=2, blank=True, null=True)
    
    class Meta:
        managed = False
        db_table = 'reporte_ventas'
        
    def __str__(self):
            return f"{self.cliente} - {self.producto}"
    
