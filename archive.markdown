---
layout: page
title: Archive
permalink: /archive/
---

{% for tag in site.tags %}
  <h3>{{ tag[0] }}</h3>
  <ul>
    {% for post in tag[1] %}
      <li><a id="{{ tag[0] }}" href="{{ post.url | prepend: site.baseurl | prepend: site.url }}">{{ post.title }}</a></li>
    {% endfor %}
  </ul>
{% endfor %}