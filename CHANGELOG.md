## [4.1.0] - Release

- **Breaking:** migrated from Flutter's deprecated `package:flutter/material.dart` to the official `material_ui` package. `IntlPhoneField` and the country picker dialog now work inside apps built with `material_ui` (Flutter 3.47+).
- `decoration` and `PickerDialogStyle.searchFieldInputDecoration` now take `material_ui`'s `InputDecoration`. Apps must import `package:material_ui/material_ui.dart` (not `package:flutter/material.dart`) to pass them.
- Set minimum version of dart: `3.13.0` & flutter: `3.47.0` in pubspec.yaml.
- Added `material_ui: ^1.13.0` as a dependency.
- Example app migrated to `material_ui`, with a widget test covering typing a number, opening the country picker, searching and selecting a country.
- README: added a Requirements section. Apps still on `package:flutter/material.dart` should pin `intl_phone_field_v2: 4.0.5`.

## [4.0.5] - Release

- Set mininum version of dart: `3.7.0` & flutter: `3.29.0` in pubspec.yaml.

## [4.0.4] - Release

- Flutter web flag image issue fixed.

## [4.0.3] - Release

- Updated dependencies and adding support for Flutter 3.35.4.

## [4.0.2] - Release

- Updated dependencies and adding support for Flutter 3.29.3.
- Add `completeNumberWithPlus` getter method on `PhoneNumber` class to get the complete phone number with the country code and plus sign.

## [4.0.1] - Release

- Updated dependencies and adding support for Flutter 3.27.1.

## [4.0.0] - Release

- Updated dependencies and adding support for Flutter 3.22.3.
- `currencyName` `currencySymbol` field added for each country to display currency symbol and name.
- Add `minLines` `maxLines` `expands` `onTapOutside` parameters.
- Fix the validation issue when the phone number is empty.
- Enhance the search functionality. Now the search is case-insensitive and supports searching by country name, dial code, and country code and currency name.

## [3.3.0] - Release

- Add `magnifierConfiguration` to customize the magnifier.
- Add `formFieldKey` for the phone input text field key.
- Update phone number length of several countries.

## [3.2.0] - Release

- Add `autofillHints` and disable posibility.
- Improve search (#243).
- Sort countries by name ascending (#243).
- Use flag emoji instead of images on mobile (#243).
- Add country name translations (#243).
- Fix `initialCountryCode` and add dial code support (58152d7cbefaf410c710d2e64680a9e4dd6015dd and 43362292198abc03ea1ce642ed5baa33b9fd8445).
- Add [flutter_lints](https://pub.dev/packages/flutter_lints) (6c19cbec745502e3865b9190cd1d399f7e909ddb).
- Update phone number length of several countries.

## [3.1.0] - Release

- **Breaking** `validator` function parameter type is [PhoneNumber] now instead of [String].
- Add `width` property to [PickerDialogStyle]
- Add `flagsButtonMargin` property
- Update phone number length of several countries.

## [3.0.1] - Release

- Fix [#146](https://github.com/vanshg395/intl_phone_field/issues/146)

## [3.0.0] - Release

- Add minimal country length.
- Update minimum and maximum length of phone numbers of several countries.
- Support country search by dial code.
- Move flag button to TextFormField's `prefixIcon` (always displayed and get rid of alignment issues).
- Add `dropdownTextStyle`, customize style use for the country dial code.
- Add `disableLengthCheck`, disable view minimum and maximum length check.
- Add a CountryPickerDialog widget and PickerDialogStyle (set of styles to allow the country search dialog customization).
- Add `flagsButtonPadding`, set custom padding around flag button.
- Add `invalidNumberMessage`, te message to be displayed on validation error.
- Add cursor customization options: `cursorColor`, `cursorHeight`, `cursorRadius`, `cursorWidth` and `showCursor`.
- Switch from country List of Maps to List of Country objects.
- `keyboardAppearance` use default `ThemeData.brightness`
- **Breaking** Rename `dropDownIcon` to `dropdownIcon` and `iconPosition` to `dropdownIconPosition`.
- **Breaking** Remove `autovalidate`.
- **Breaking** Add asynchronous validation.

## [2.1.0] - Added more parameters

- **Breaking** dropDownArrowIcon and dropDownArrowColor parameters are now replaced by dropDownIcon.
- Control autovalidateMode of text input added.
- showCountryFlag param added.
- textAlignVertical param added.
- Icon position feature added.
- Setting enabled to false disable the dropdown button too.
- Update maximum length of phone numbers of several countries.
- Minor fixes.

## [2.0.1] - Release

- Update maximum length of phone numbers of several countries.
- Add dropDownArrowIcon parameter.

## [2.0.0] - Null-Safe Compatibility.

- Package is now null-safe.
- onCountryChanged param added.
- Other Fixes.

## [1.4.2] - Improved Documentation.

- Color change for Dropdown Icon and Dialog is now added.

## [1.4.1] - Improved Documentation.

- More Documentation added for properties.

## [1.4.0] - Bug Fixes and improvements.

- Searchbar label text can be now set.
- Picker popup bug fixed.

## [1.3.0] - Added more parameters

- Initial Value can now be set.
- Phone field now returns ISO County code as well in onSaved, onChanged.
- Minor fixes.

## [1.2.0] - Added more common parameters

- Added some more necessary parameters available for a normal textfield.
- Minor fixes.

## [1.1.0] - Added Styling Elements

- Added styling of the country selection button.
- Added support for input formatters.
- Minor fixes.

## [1.0.1] - Release

- A Basic validator added.
- Updated README.

## [1.0.0] - Release

- A Custom Phone Input TextFormField.
