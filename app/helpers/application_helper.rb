module ApplicationHelper
  include HeroiconHelper

  # Irish tricolor flag SVG (green, white, orange)
  def irish_flag_icon(css_class: "w-5 h-4 inline-block rounded-sm")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 30 20",
                class: css_class, "aria-label": "Ireland", role: "img") do
      safe_join([
        tag.rect(x: "0",  y: "0", width: "10", height: "20", fill: "#169b62"),
        tag.rect(x: "10", y: "0", width: "10", height: "20", fill: "#ffffff"),
        tag.rect(x: "20", y: "0", width: "10", height: "20", fill: "#ff883e"),
      ])
    end
  end
  def x_icon(css_class: "w-4 h-4")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                fill: "currentColor", class: css_class, "aria-hidden": "true") do
      tag.path(d: "M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-4.714-6.231-5.401 6.231H2.746l7.73-8.835L1.254 2.25H8.08l4.253 5.622zm-1.161 17.52h1.833L7.084 4.126H5.117z")
    end
  end
end
