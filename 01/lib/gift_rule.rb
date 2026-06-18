class GiftRule
  CONDITION_ITEMS = 3
  EXTRA_ITEM_BONUS = 1
  NO_EXTRA_ITEM_BONUS = 0

  def extra_item (items)
    items_count = items.count
    items_count >= CONDITION_ITEMS ? items_count + EXTRA_ITEM_BONUS : NO_EXTRA_ITEM_BONUS
  end
end