module Admin
  module ApplicationHelper

    # Handles cases such as root where we can arrive at the same page through more than one path
    def current_path? path
      if path.is_a? Array
        path.select { |p| current_page?(p) }.first
      else
        if current_page?(path)
          path
        end
      end
    end

    def nav_item label, path

      klasses = ['nav-link']
      aria = nil
      if current_path = current_path?(path)
        klasses << 'active'
        aria = { current: 'page' }
      end

      content_tag :li, class: 'nav-item' do
        link_to label, (current_path ? current_path : path), class: klasses.join(' '), aria: aria
      end
    end

  end
end
