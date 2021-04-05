module Admin
  module ApplicationHelper

    def current_path? path
      compare = '/'+controller_path
      compare == path
    end

    def nav_item label, path

      klasses = ['nav-link']
      aria = nil
      if current_path?(path)
        klasses << 'active'
        aria = { current: 'page' }
      end

      content_tag :li, class: 'nav-item' do
        link_to label, path, class: klasses.join(' '), aria: aria
      end

    end

    def subnav_item label, path, current
      klasses = %w[list-group-item list-group-item-action]
      if current
        klasses << 'active'
      end
      link_to label, path, class: klasses, aria: { current: current }
    end

  end
end
