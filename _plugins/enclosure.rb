require 'net/http'
require 'shellwords'

module Jekyll
  class EnclosureTag < Liquid::Tag
    
    def initialize(tag_name, text, tokens)
      super
      @text = text
    end
    
    def render(context)
      path = Liquid::Template.parse(@text).render(context).strip
      return '' if path.empty?

      site = context.registers[:site]
      size = 0
      type = ''
      if path.start_with?('http')
        response = http.request_head(path)
        size = response['content-length']
        type = response['content-type']
      else
        local_path = File.join(Dir.pwd, path)
        return '' unless File.file?(local_path)

        size = File.size(local_path)
        type = `file --mime-type -b #{Shellwords.escape(local_path)}`.chomp
        path = "#{site.config['url']}#{site.baseurl}#{path}"
      end
      "<enclosure url=\"#{path}\" length=\"#{size}\" type=\"#{type}\" />"
    end
  end
end

Liquid::Template.register_tag('enclosure', Jekyll::EnclosureTag)

