require "application_system_test_case"

class UfsTest < ApplicationSystemTestCase
  setup do
    @uf = ufs(:one)
  end

  test "visiting the index" do
    visit ufs_url
    assert_selector "h1", text: "Ufs"
  end

  test "should create uf" do
    visit ufs_url
    click_on "New uf"

    fill_in "Amount", with: @uf.amount
    fill_in "Date", with: @uf.date
    click_on "Create Uf"

    assert_text "Uf was successfully created"
    click_on "Back"
  end

  test "should update Uf" do
    visit uf_url(@uf)
    click_on "Edit this uf", match: :first

    fill_in "Amount", with: @uf.amount
    fill_in "Date", with: @uf.date
    click_on "Update Uf"

    assert_text "Uf was successfully updated"
    click_on "Back"
  end

  test "should destroy Uf" do
    visit uf_url(@uf)
    click_on "Destroy this uf", match: :first

    assert_text "Uf was successfully destroyed"
  end
end
