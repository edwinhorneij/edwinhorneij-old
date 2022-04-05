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

    def admin_show_link(obj)
      path = polymorphic_path([:admin, obj])
      link_to('<i class="bi-pencil"></i>'.html_safe, path)
    end

    def admin_edit_link(obj)
      path = edit_polymorphic_path [:admin, obj].flatten
      link_to('<i class="bi-pencil"></i>'.html_safe, path)
    end

    def admin_deactivate_link(obj)
      path = polymorphic_path([:admin, obj], action: :deactivate)
      html_options = { data: { turbo_method: :patch }, aria: { label: 'Deactivate' }, title: 'Deactivate' }
      link_to('<i class="bi-toggle-on"></i>'.html_safe, path, html_options)
    end

    def admin_reactivate_link(obj)
      path = polymorphic_path([:admin, obj], action: :reactivate)
      html_options = { data: { turbo_method: :patch }, aria: { label: 'Reactivate' }, title: 'Reactivate' }
      link_to('<i class="bi-toggle-off"></i>'.html_safe, path, html_options)
    end

    # def admin_destroy_link(obj)
    #   path = polymorphic_path [:admin, obj].flatten
    #   html_options = { 'data-turbo-method': :delete, 'aria-label': 'Permanently delete', title: 'Permanently delete' }
    #   html_options['data-confirm'] = if obj.is_a?(User) && current_user == obj
    #                                    'Are you sure you want to delete your account? You will not be able to sign in again.'
    #                                  else
    #                                    'Are you sure you want to permanently delete this record? This action cannot be undone.'
    #                                  end
    #   link_to(content_tag(:span, nil, { 'data-feather': 'x' }), path, html_options)
    # end

  end
end
