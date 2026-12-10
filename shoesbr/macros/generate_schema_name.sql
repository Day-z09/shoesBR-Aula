{% macro generate_schema_name(custom_schema_name,node) %}
{%- if target.name == 'dev'
    and node.package_name == 'shoesbr'
    and node.resource_type == 'model'
    and custom_schema_name in ['intermediate', 'marts'] -%}
    {{ return(custom_schema_name) }}
{%- endif -%}
    {% if custom_schema_name is not none %}
        {{ node.schema }}
    {% else %}
        {{ custom_schema_name }}
    {% endif %}
{% endmacro %}