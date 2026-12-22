# frozen_string_literal: true

module Jekyll
  # Generates an RSS 2.0 feed at /category/<slug>/feed.xml for each category.
  # Categories that normalize to the same slug (e.g. differing only in case)
  # are merged into a single feed to avoid output path collisions.
  class CategoryFeedGenerator < Generator
    safe true
    priority :low

    def generate(site)
      grouped = group_categories(site.categories)

      grouped.each do |slug, entry|
        unique_posts = entry[:posts].uniq.sort_by(&:date).reverse
        site.pages << CategoryFeedPage.new(site, slug, entry[:name], unique_posts)
      end
    end

    private

    def group_categories(categories)
      grouped = {}

      categories.each do |category, posts|
        next if category.nil? || posts.nil? || posts.empty?

        slug = Jekyll::Utils.slugify(category)
        next if slug.empty?

        entry = (grouped[slug] ||= { name: category, posts: [], max_count: 0 })
        if posts.length > entry[:max_count]
          entry[:name] = category
          entry[:max_count] = posts.length
        end
        entry[:posts].concat(posts)
      end

      grouped
    end
  end

  class CategoryFeedPage < PageWithoutAFile
    def initialize(site, slug, category, posts)
      super(site, site.source, File.join('category', slug), 'feed.xml')

      base_url = "#{site.config['url'].to_s.chomp('/')}#{site.baseurl.to_s.chomp('/')}"
      category_url = "#{base_url}/category/#{slug}/"

      data['layout'] = 'rss20'
      data['title'] = "#{site.config['title']} - #{category}"
      data['description'] = "#{site.config['description']} (#{category})"
      data['category'] = category
      data['feed_link'] = category_url
      data['feed_url'] = "#{category_url}feed.xml"
      data['posts'] = posts
    end
  end
end
