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

    def admin_edit_link(obj)
      path = edit_polymorphic_path [:admin, obj].flatten
      link_to('<i class="bi-pencil"></i>'.html_safe, path)
    end

    def admin_destroy_button(obj)
      path = polymorphic_path [:admin, obj]
      html_options = { 'data-turbo-method': :delete, 'aria-label': 'Permanently delete', title: 'Permanently delete' }
      if obj.is_a?(User) && current_user == obj
        html_options['data-confirm'] = 'Are you sure you want to delete your account? You will not be able to sign in again.'
      else
        html_options['data-confirm'] = 'Are you sure you want to permanently delete this record? This action cannot be undone.'
      end
      link_to(content_tag(:span, nil, { 'data-feather': 'x' }), path, html_options)
    end

  end
end
