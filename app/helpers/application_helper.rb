module ApplicationHelper
  def full_title(page_title = '')
    base_title = "Ruby on Rails Tutorial Sample App"
    if page_title.empty?
      base_title
    else
      page_title + " | " + base_title
    end
  end

  def nameChecker(page_title = '')
    return "NO" if page_title.nil? || page_title.empty?

    names = ["Андрей", "Тимур", "Марсель", "Артём", "Ислам"]
    page_title_down = page_title.downcase
    found_names = names.select { |name| page_title_down.include?(name.downcase) }

    if found_names.length > 0
      return "YES"
    else
      return "NO"
    end

  end

end
