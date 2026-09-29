from django.templatetags.static import static
from django.urls import reverse
from jinja2 import Environment

def add_class(field, css_class):
    return field.as_widget(attrs={"class": css_class})

def environment(**options):
    env = Environment(**options)
    env.globals.update({
        "static": static,
        "url": reverse,
    })
    env.filters.update({
        "add_class": add_class,
    })
    return env