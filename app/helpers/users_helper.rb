module UsersHelper
  def avatar_for(user, size: 80)
    # Генерируем уникальный цвет на основе email
    color = Digest::MD5.hexdigest(user.email.downcase)[0..5]
    background_color = "##{color}"
    
    # Создаем SVG аватар локально
    svg_content = generate_avatar_svg(user.name, background_color, size)
    
    # Используем safe_concat для вывода SVG
    svg_content.html_safe
  end
  
  private
  
  def generate_avatar_svg(name, color, size)
    initials = name.split.map(&:first).join.upcase[0..1]
    
    <<~SVG
      <svg width="#{size}" height="#{size}" xmlns="http://www.w3.org/2000/svg">
        <rect width="100%" height="100%" fill="#{color}"/>
        <text x="50%" y="50%" font-family="Arial, sans-serif" font-size="#{size/2}" 
              fill="black" text-anchor="middle" dy=".3em">#{initials}</text>
      </svg>
    SVG
  end
end