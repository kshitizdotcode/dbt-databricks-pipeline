{% macro slugify(value) -%}
    {{- return(value | lower | trim | replace(' ', '_')) -}}
{%- endmacro %}