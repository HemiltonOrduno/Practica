from django.shortcuts import render
from django.db.models import Sum
from .models import ReporteVentas



def tabla_ventas (request) :
    ventas = ReporteVentas.objects.all()
    
    vendedor = request.GET.get('vendedor')
    cliente = request.GET.get('cliente')
    
    if vendedor :
        ventas = ventas.filter(vendedor_nombre__icontains=vendedor)
    if cliente :
        ventas = ventas.filter(cliente__icontains=cliente)
        
        
    total_general = ventas.aggregate(suma=Sum('total_venta'))['suma'] or 0
    
    context = {
        'ventas': ventas,
        'total_general': total_general,
        'vendedor_filtro': vendedor or '',
        'cliente_filtro': cliente or '',
    }
    
    return render(request, 'reportes/tabla_ventas.html', context)



