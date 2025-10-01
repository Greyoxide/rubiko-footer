module RubikoFooter
  module ViewHelpers
    def rubiko_footer(options = {})
      background_color = options[:background] || "#0a1929"
      foreground_color = options[:foreground] || "#7dd3fc"
      
      footer_styles = "padding: 20px; text-align: center; background-color: #{background_color};"
      content_styles = "display: inline-flex; align-items: center; gap: 8px; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif; font-size: 14px; color: #{foreground_color};"
      link_styles = "color: #{foreground_color}; text-decoration: none; font-weight: 500; display: inline-flex; align-items: center; gap: 6px; font-size: 14px;"
      svg_styles = "width: 16px; height: 16px; display: inline-block; vertical-align: middle; flex-shrink: 0;"
      
      rubiko_svg = <<~SVG
        <svg width="100%" height="100%" viewBox="0 0 184 184" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xml:space="preserve" xmlns:serif="http://www.serif.com/" style="fill-rule:evenodd;clip-rule:evenodd;stroke-linejoin:round;stroke-miterlimit:2;">
          <g transform="matrix(1,0,0,1,-7842.25,-6446.1)">
            <g transform="matrix(4.19395,0,0,1,-26588.6,686.759)">
              <g transform="matrix(0.0473336,0,0,0.198515,7844.69,4886.75)">
                <path d="M7961.3,4743.48C7965.2,4739.58 7966.37,4733.72 7964.26,4728.63C7962.15,4723.53 7957.18,4720.21 7951.67,4720.21C7891.36,4720.21 7765.47,4720.21 7723.93,4720.21C7716.4,4720.21 7710.3,4714.11 7710.3,4706.59C7710.3,4653.67 7710.3,4462.17 7710.3,4409.26C7710.3,4401.73 7716.4,4395.63 7723.93,4395.63C7780.03,4395.63 7991.89,4395.63 8029.24,4395.63C8032.86,4395.63 8036.33,4397.06 8038.88,4399.62C8066.13,4426.86 8225.43,4586.16 8285.89,4646.63C8289.79,4650.53 8295.65,4651.69 8300.74,4649.58C8305.83,4647.47 8309.15,4642.5 8309.15,4636.99C8309.15,4576.68 8309.15,4450.8 8309.15,4409.26C8309.15,4401.73 8315.26,4395.63 8322.78,4395.63C8375.69,4395.63 8567.2,4395.63 8620.11,4395.63C8627.64,4395.63 8633.74,4401.73 8633.74,4409.26C8633.74,4465.35 8633.74,4677.21 8633.74,4714.57C8633.74,4718.18 8632.31,4721.65 8629.75,4724.21C8602.5,4751.45 8443.2,4910.75 8382.74,4971.22C8378.84,4975.11 8377.68,4980.97 8379.79,4986.07C8381.9,4991.16 8386.86,4994.48 8392.38,4994.48C8452.69,4994.48 8578.57,4994.48 8620.11,4994.48C8627.64,4994.48 8633.74,5000.58 8633.74,5008.11C8633.74,5061.02 8633.74,5252.53 8633.74,5305.44C8633.74,5312.96 8627.64,5319.07 8620.11,5319.07C8564.02,5319.07 8352.16,5319.07 8314.8,5319.07C8311.18,5319.07 8307.72,5317.63 8305.16,5315.07C8277.92,5287.83 8118.62,5128.53 8058.15,5068.07C8054.26,5064.17 8048.4,5063 8043.3,5065.11C8038.21,5067.22 8034.89,5072.19 8034.89,5077.7C8034.89,5138.01 8034.89,5263.89 8034.89,5305.44C8034.89,5312.96 8028.79,5319.07 8021.26,5319.07C7968.35,5319.07 7776.84,5319.07 7723.93,5319.07C7716.4,5319.07 7710.3,5312.96 7710.3,5305.44C7710.3,5249.34 7710.3,5037.48 7710.3,5000.12C7710.3,4996.51 7711.74,4993.04 7714.29,4490.49C7741.54,4963.24 7900.84,4803.94 7961.3,4743.48ZM8309.15,4733.84C8309.15,4726.32 8303.05,4720.21 8295.53,4720.21C8248.78,4720.21 8095.26,4720.21 8048.52,4720.21C8040.99,4720.21 8034.89,4726.32 8034.89,4733.84L8034.89,4980.85C8034.89,4988.38 8040.99,4994.48 8048.52,4994.48L8295.53,4994.48C8303.05,4994.48 8309.15,4988.38 8309.15,4980.85C8309.15,4934.11 8309.15,4780.59 8309.15,4733.84Z" style="fill:#{foreground_color};"/>
              </g>
            </g>
          </g>
        </svg>
      SVG
      
      content_tag(:footer, class: "rubiko-footer #{options[:class]}", style: footer_styles) do
        content_tag(:div, class: "rubiko-footer-content", style: content_styles) do
          powered_by_html = content_tag(:span, "Powered by")
          
          link_html = content_tag(:a, href: "https://rubiko.io", style: link_styles, target: "_blank", rel: "noopener") do
            concat content_tag(:span, rubiko_svg.html_safe, style: svg_styles)
            concat content_tag(:span, "rubiko.io")
          end
          
          concat powered_by_html
          concat " "
          concat link_html
        end
      end
    end
  end
end
