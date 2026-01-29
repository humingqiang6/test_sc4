from django.shortcuts import render


def my_view(request):
    """A Django view that renders a template."""
    return render(request, 'my_template.html')
