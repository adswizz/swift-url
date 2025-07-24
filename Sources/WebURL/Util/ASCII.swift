// Copyright The swift-url Contributors.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

/// An ASCII character.
///

internal struct ASCII {

  /// The Unicode codepoint of this character (also the value of this character's UTF8 code-unit).
  /// This value is validated at construction to be in the range `0..<128`.
  ///
  
  internal let codePoint: UInt8
}

extension ASCII {

  /// Creates an `ASCII` value without checking that it is really within the ASCII range.
  /// This can have dangerous repercussions and **should not be used outside of the "ASCII.swift" file**.
  ///
  /// > Important:
  /// > Some lookup tables assume an `ASCII` value's codePoint is within the range `0..<128`
  /// > and will over-read their buffers if that is not true.
  /// >
  /// > Do not use this initializer if the value is not a literal, or a local UInt8 that was previously checked.
  /// >
  /// > In particular, note that elements of generic Collections **are not safe** - a user-supplied Collection
  /// > might have bugs, and might return a different element on subsequent access to the same location.
  /// > Even in that case where the source of the bug is external code, it would be unacceptable to violate
  /// > memory safety.
  /// >
  /// > Use the checked (failable) initializers instead.
  ///
   @inline(__always)
  internal init(_unsafeUnchecked v: UInt8) {
    assert(v & 0x7F == v, "Not an ASCII code point")
    self.codePoint = v
  }

   @inline(__always)
  internal init?(_ v: UInt8) {
    guard v & 0x7F == v else { return nil }
    self.init(_unsafeUnchecked: v)
  }

   @inline(__always)
  internal init?(flatMap v: UInt8?) {
    guard let byte = v, byte & 0x7F == byte else { return nil }
    self.init(_unsafeUnchecked: byte)
  }
}

// Standard protocols.

extension ASCII: Comparable, Equatable, CustomStringConvertible {

   @inline(__always)
  internal static func < (lhs: ASCII, rhs: ASCII) -> Bool {
    lhs.codePoint < rhs.codePoint
  }

   @inline(__always)
  internal static func == (lhs: ASCII, rhs: ASCII) -> Bool {
    lhs.codePoint == rhs.codePoint
  }

  
  internal var description: String {
    String(decoding: CollectionOfOne(codePoint), as: UTF8.self)
  }
}


// --------------------------------------------
// MARK: - Character table
// --------------------------------------------


// swift-format-ignore
extension ASCII {

    // C0 Control Characters.
     static var null                  : ASCII { ASCII(_unsafeUnchecked: 0x00) }
     static var startOfHeading        : ASCII { ASCII(_unsafeUnchecked: 0x01) }
     static var startOfText           : ASCII { ASCII(_unsafeUnchecked: 0x02) }
     static var endOfText             : ASCII { ASCII(_unsafeUnchecked: 0x03) }
     static var endOfTransmission     : ASCII { ASCII(_unsafeUnchecked: 0x04) }
     static var enquiry               : ASCII { ASCII(_unsafeUnchecked: 0x05) }
     static var acknowledge           : ASCII { ASCII(_unsafeUnchecked: 0x06) }
     static var bell                  : ASCII { ASCII(_unsafeUnchecked: 0x07) }
     static var backspace             : ASCII { ASCII(_unsafeUnchecked: 0x08) }
     static var horizontalTab         : ASCII { ASCII(_unsafeUnchecked: 0x09) }
     static var lineFeed              : ASCII { ASCII(_unsafeUnchecked: 0x0A) }
     static var verticalTab           : ASCII { ASCII(_unsafeUnchecked: 0x0B) }
     static var formFeed              : ASCII { ASCII(_unsafeUnchecked: 0x0C) }
     static var carriageReturn        : ASCII { ASCII(_unsafeUnchecked: 0x0D) }
     static var shiftOut              : ASCII { ASCII(_unsafeUnchecked: 0x0E) }
     static var shiftIn               : ASCII { ASCII(_unsafeUnchecked: 0x0F) }
     static var dataLinkEscape        : ASCII { ASCII(_unsafeUnchecked: 0x10) }
     static var deviceControl1        : ASCII { ASCII(_unsafeUnchecked: 0x11) }
     static var deviceControl2        : ASCII { ASCII(_unsafeUnchecked: 0x12) }
     static var deviceControl3        : ASCII { ASCII(_unsafeUnchecked: 0x13) }
     static var deviceControl4        : ASCII { ASCII(_unsafeUnchecked: 0x14) }
     static var negativeAcknowledge   : ASCII { ASCII(_unsafeUnchecked: 0x15) }
     static var synchronousIdle       : ASCII { ASCII(_unsafeUnchecked: 0x16) }
     static var endOfTransmissionBlock: ASCII { ASCII(_unsafeUnchecked: 0x17) }
     static var cancel                : ASCII { ASCII(_unsafeUnchecked: 0x18) }
     static var endOfMedium           : ASCII { ASCII(_unsafeUnchecked: 0x19) }
     static var substitute            : ASCII { ASCII(_unsafeUnchecked: 0x1A) }
     static var escape                : ASCII { ASCII(_unsafeUnchecked: 0x1B) }
     static var fileSeparator         : ASCII { ASCII(_unsafeUnchecked: 0x1C) }
     static var groupSeparator        : ASCII { ASCII(_unsafeUnchecked: 0x1D) }
     static var recordSeparator       : ASCII { ASCII(_unsafeUnchecked: 0x1E) }
     static var unitSeparator         : ASCII { ASCII(_unsafeUnchecked: 0x1F) }
    // Special Characters.
     static var space              : ASCII { ASCII(_unsafeUnchecked: 0x20) }
     static var exclamationMark    : ASCII { ASCII(_unsafeUnchecked: 0x21) }
     static var doubleQuotationMark: ASCII { ASCII(_unsafeUnchecked: 0x22) }
     static var numberSign         : ASCII { ASCII(_unsafeUnchecked: 0x23) }
     static var dollarSign         : ASCII { ASCII(_unsafeUnchecked: 0x24) }
     static var percentSign        : ASCII { ASCII(_unsafeUnchecked: 0x25) }
     static var ampersand          : ASCII { ASCII(_unsafeUnchecked: 0x26) }
     static var apostrophe         : ASCII { ASCII(_unsafeUnchecked: 0x27) }
     static var leftParenthesis    : ASCII { ASCII(_unsafeUnchecked: 0x28) }
     static var rightParenthesis   : ASCII { ASCII(_unsafeUnchecked: 0x29) }
     static var asterisk           : ASCII { ASCII(_unsafeUnchecked: 0x2A) }
     static var plus               : ASCII { ASCII(_unsafeUnchecked: 0x2B) }
     static var comma              : ASCII { ASCII(_unsafeUnchecked: 0x2C) }
     static var minus              : ASCII { ASCII(_unsafeUnchecked: 0x2D) }
     static var period             : ASCII { ASCII(_unsafeUnchecked: 0x2E) }
     static var forwardSlash       : ASCII { ASCII(_unsafeUnchecked: 0x2F) }
    // Numbers.
     static var n0: ASCII { ASCII(_unsafeUnchecked: 0x30) }
     static var n1: ASCII { ASCII(_unsafeUnchecked: 0x31) }
     static var n2: ASCII { ASCII(_unsafeUnchecked: 0x32) }
     static var n3: ASCII { ASCII(_unsafeUnchecked: 0x33) }
     static var n4: ASCII { ASCII(_unsafeUnchecked: 0x34) }
     static var n5: ASCII { ASCII(_unsafeUnchecked: 0x35) }
     static var n6: ASCII { ASCII(_unsafeUnchecked: 0x36) }
     static var n7: ASCII { ASCII(_unsafeUnchecked: 0x37) }
     static var n8: ASCII { ASCII(_unsafeUnchecked: 0x38) }
     static var n9: ASCII { ASCII(_unsafeUnchecked: 0x39) }
    // Some punctuation.
     static var colon          : ASCII { ASCII(_unsafeUnchecked: 0x3A) }
     static var semicolon      : ASCII { ASCII(_unsafeUnchecked: 0x3B) }
     static var lessThanSign   : ASCII { ASCII(_unsafeUnchecked: 0x3C) }
     static var equalSign      : ASCII { ASCII(_unsafeUnchecked: 0x3D) }
     static var greaterThanSign: ASCII { ASCII(_unsafeUnchecked: 0x3E) }
     static var questionMark   : ASCII { ASCII(_unsafeUnchecked: 0x3F) }
     static var commercialAt   : ASCII { ASCII(_unsafeUnchecked: 0x40) }
    // Upper-case letters.
     static var A: ASCII { ASCII(_unsafeUnchecked: 0x41) }
     static var B: ASCII { ASCII(_unsafeUnchecked: 0x42) }
     static var C: ASCII { ASCII(_unsafeUnchecked: 0x43) }
     static var D: ASCII { ASCII(_unsafeUnchecked: 0x44) }
     static var E: ASCII { ASCII(_unsafeUnchecked: 0x45) }
     static var F: ASCII { ASCII(_unsafeUnchecked: 0x46) }
     static var G: ASCII { ASCII(_unsafeUnchecked: 0x47) }
     static var H: ASCII { ASCII(_unsafeUnchecked: 0x48) }
     static var I: ASCII { ASCII(_unsafeUnchecked: 0x49) }
     static var J: ASCII { ASCII(_unsafeUnchecked: 0x4A) }
     static var K: ASCII { ASCII(_unsafeUnchecked: 0x4B) }
     static var L: ASCII { ASCII(_unsafeUnchecked: 0x4C) }
     static var M: ASCII { ASCII(_unsafeUnchecked: 0x4D) }
     static var N: ASCII { ASCII(_unsafeUnchecked: 0x4E) }
     static var O: ASCII { ASCII(_unsafeUnchecked: 0x4F) }
     static var P: ASCII { ASCII(_unsafeUnchecked: 0x50) }
     static var Q: ASCII { ASCII(_unsafeUnchecked: 0x51) }
     static var R: ASCII { ASCII(_unsafeUnchecked: 0x52) }
     static var S: ASCII { ASCII(_unsafeUnchecked: 0x53) }
     static var T: ASCII { ASCII(_unsafeUnchecked: 0x54) }
     static var U: ASCII { ASCII(_unsafeUnchecked: 0x55) }
     static var V: ASCII { ASCII(_unsafeUnchecked: 0x56) }
     static var W: ASCII { ASCII(_unsafeUnchecked: 0x57) }
     static var X: ASCII { ASCII(_unsafeUnchecked: 0x58) }
     static var Y: ASCII { ASCII(_unsafeUnchecked: 0x59) }
     static var Z: ASCII { ASCII(_unsafeUnchecked: 0x5A) }
    // More special characters.
     static var leftSquareBracket : ASCII { ASCII(_unsafeUnchecked: 0x5B) }
     static var backslash         : ASCII { ASCII(_unsafeUnchecked: 0x5C) }
     static var rightSquareBracket: ASCII { ASCII(_unsafeUnchecked: 0x5D) }
     static var circumflexAccent  : ASCII { ASCII(_unsafeUnchecked: 0x5E) }
     static var underscore        : ASCII { ASCII(_unsafeUnchecked: 0x5F) }
     static var backtick          : ASCII { ASCII(_unsafeUnchecked: 0x60) }
    // Lower-case letters.
     static var a: ASCII { ASCII(_unsafeUnchecked: 0x61) }
     static var b: ASCII { ASCII(_unsafeUnchecked: 0x62) }
     static var c: ASCII { ASCII(_unsafeUnchecked: 0x63) }
     static var d: ASCII { ASCII(_unsafeUnchecked: 0x64) }
     static var e: ASCII { ASCII(_unsafeUnchecked: 0x65) }
     static var f: ASCII { ASCII(_unsafeUnchecked: 0x66) }
     static var g: ASCII { ASCII(_unsafeUnchecked: 0x67) }
     static var h: ASCII { ASCII(_unsafeUnchecked: 0x68) }
     static var i: ASCII { ASCII(_unsafeUnchecked: 0x69) }
     static var j: ASCII { ASCII(_unsafeUnchecked: 0x6A) }
     static var k: ASCII { ASCII(_unsafeUnchecked: 0x6B) }
     static var l: ASCII { ASCII(_unsafeUnchecked: 0x6C) }
     static var m: ASCII { ASCII(_unsafeUnchecked: 0x6D) }
     static var n: ASCII { ASCII(_unsafeUnchecked: 0x6E) }
     static var o: ASCII { ASCII(_unsafeUnchecked: 0x6F) }
     static var p: ASCII { ASCII(_unsafeUnchecked: 0x70) }
     static var q: ASCII { ASCII(_unsafeUnchecked: 0x71) }
     static var r: ASCII { ASCII(_unsafeUnchecked: 0x72) }
     static var s: ASCII { ASCII(_unsafeUnchecked: 0x73) }
     static var t: ASCII { ASCII(_unsafeUnchecked: 0x74) }
     static var u: ASCII { ASCII(_unsafeUnchecked: 0x75) }
     static var v: ASCII { ASCII(_unsafeUnchecked: 0x76) }
     static var w: ASCII { ASCII(_unsafeUnchecked: 0x77) }
     static var x: ASCII { ASCII(_unsafeUnchecked: 0x78) }
     static var y: ASCII { ASCII(_unsafeUnchecked: 0x79) }
     static var z: ASCII { ASCII(_unsafeUnchecked: 0x7A) }
    // More special characters.
     static var leftCurlyBracket : ASCII { ASCII(_unsafeUnchecked: 0x7B) }
     static var verticalBar      : ASCII { ASCII(_unsafeUnchecked: 0x7C) }
     static var rightCurlyBracket: ASCII { ASCII(_unsafeUnchecked: 0x7D) }
     static var tilde            : ASCII { ASCII(_unsafeUnchecked: 0x7E) }
     static var delete           : ASCII { ASCII(_unsafeUnchecked: 0x7F) }
}


// --------------------------------------------
// MARK: - Character classes
// --------------------------------------------


extension ASCII {

  
  internal struct ranges {

    
    internal static var c0Control: Range<ASCII> {
      ASCII(_unsafeUnchecked: 0x00)..<ASCII(_unsafeUnchecked: 0x20)
    }

    
    internal static var digits: Range<ASCII> {
      ASCII(_unsafeUnchecked: 0x30)..<ASCII(_unsafeUnchecked: 0x3A)
    }

    
    internal static var uppercaseAlpha: Range<ASCII> {
      ASCII(_unsafeUnchecked: 0x41)..<ASCII(_unsafeUnchecked: 0x5B)
    }

    
    internal static var lowercaseAlpha: Range<ASCII> {
      ASCII(_unsafeUnchecked: 0x61)..<ASCII(_unsafeUnchecked: 0x7B)
    }
  }

  /// Whether or not this is an uppercase alpha character (A-Z).
  ///
  
  internal var isUppercaseAlpha: Bool {
    return ASCII.ranges.uppercaseAlpha.contains(self)
  }

  /// Whether or not this is an alpha character (a-z, A-Z).
  ///
  
  internal var isAlpha: Bool {
    let uppercased = ASCII(_unsafeUnchecked: codePoint & 0b11011111)
    return uppercased.isUppercaseAlpha
  }

  /// Whether or not this is a decimal digit (0-9).
  ///
  
  internal var isDigit: Bool {
    ASCII.ranges.digits.contains(self)
  }

  /// Whether or not this is an alphanumeric character (a-z, A-Z, 0-9).
  ///
  
  internal var isAlphaNumeric: Bool {
    isAlpha || isDigit
  }

  /// Whether or not this is a hex digit (a-f, A-F, 0-9).
  ///
  
  internal var isHexDigit: Bool {
    hexNumberValue != nil
  }
}


// --------------------------------------------
// MARK: - Parsing and printing
// --------------------------------------------


 internal let DC: Int8 = -1
// swift-format-ignore
 internal let _parseHex_table: [Int8] = [
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC, // 48 invalid chars.
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC,
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC,
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC,
    DC, DC, DC, DC, DC, DC, DC, DC,
    00, 01, 02, 03, 04, 05, 06, 07, 08, 09, // numbers 0-9
    DC, DC, DC, DC, DC, DC, DC,             // 7 invalid chars from ':' to '@'
    10, 11, 12, 13, 14, 15,                 // uppercase A-F
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC, // 20 invalid chars G-Z
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC,
    DC, DC, DC, DC, DC, DC,                 // 6 invalid chars from '[' to '`'
    10, 11, 12, 13, 14, 15,                 // lowercase a-f
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC, // 20 invalid chars g-z
    DC, DC, DC, DC, DC, DC, DC, DC, DC, DC,
    DC, DC, DC, DC, DC,                     // 5 invalid chars from '{' to '(delete)'
]

extension ASCII {

  /// If this character is a hex digit, returns the digit's numeric value.
  ///
  
  internal var hexNumberValue: UInt8? {
    let numericValue = _parseHex_table.withUnsafeBufferPointer { $0[Int(codePoint)] }
    return numericValue < 0 ? nil : UInt8(bitPattern: numericValue)
  }

  /// If this character is a decimal digit, returns the digit's numeric value.
  ///
  
  internal var decimalNumberValue: UInt8? {
    hexNumberValue.flatMap { $0 < 10 ? $0 : nil }
  }
}

extension ASCII {

  /// Returns the uppercase hex digit corresponding to the low nibble of `number`.
  ///
  
  internal static func uppercaseHexDigit(of number: UInt8) -> ASCII {
    let table: StaticString = "0123456789ABCDEF"
    return table.withUTF8Buffer { table in
      ASCII(_unsafeUnchecked: table[Int(number & 0x0F)])
    }
  }

  /// Returns the lowercase hex digit corresponding to the low nibble of `number`.
  ///
  
  internal static func lowercaseHexDigit(of number: UInt8) -> ASCII {
    let table: StaticString = "0123456789abcdef"
    return table.withUTF8Buffer { table in
      ASCII(_unsafeUnchecked: table[Int(number & 0x0F)])
    }
  }

  /// If `number` is in the range `0..<10`, returns the decimal digit corresponding to the value of `number`.
  ///
  
  internal static func decimalDigit(of number: UInt8) -> ASCII? {
    return number < 10 ? uppercaseHexDigit(of: number) : nil
  }

  /// Prints the decimal representation of `number` to the memory location given by `stringBuffer`.
  /// A maximum of 3 bytes will be written.
  ///
  /// - returns:  The number of bytes written to `stringBuffer`.
  ///
  
  internal static func writeDecimalString(for number: UInt8, to stringBuffer: UnsafeMutableRawPointer) -> UInt8 {

    var count: UInt8 = 0
    var remaining = number
    do {
      let digit: UInt8
      (digit, remaining) = remaining.quotientAndRemainder(dividingBy: 100)
      if digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: digit))!.codePoint,
          toByteOffset: 0,
          as: UInt8.self
        )
        count += 1
      }
    }
    do {
      let digit: UInt8
      (digit, remaining) = remaining.quotientAndRemainder(dividingBy: 10)
      if count != 0 || digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: digit))!.codePoint,
          toByteOffset: Int(count),
          as: UInt8.self
        )
        count += 1
      }
    }
    stringBuffer.storeBytes(
      of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: remaining))!.codePoint,
      toByteOffset: Int(count),
      as: UInt8.self
    )
    count += 1
    return count
  }

  /// Prints the decimal representation of `number` to the memory location given by `stringBuffer`.
  /// The amount of space required is given by `lengthOfDecimalString(for: UInt16)`, and is `1...5` bytes.
  ///
  /// - returns:  The number of bytes written to `stringBuffer`.
  ///
  
  internal static func writeDecimalString(for number: UInt16, to stringBuffer: UnsafeMutableRawPointer) -> UInt8 {

    var count: UInt8 = 0
    var remaining = number
    do {
      let digit: UInt16
      (digit, remaining) = remaining.quotientAndRemainder(dividingBy: 10000)
      if digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: digit))!.codePoint,
          toByteOffset: 0,
          as: UInt8.self
        )
        count += 1
      }
    }
    do {
      let digit: UInt16
      (digit, remaining) = remaining.quotientAndRemainder(dividingBy: 1000)
      if count != 0 || digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: digit))!.codePoint,
          toByteOffset: Int(count),
          as: UInt8.self
        )
        count += 1
      }
    }
    do {
      let digit: UInt16
      (digit, remaining) = remaining.quotientAndRemainder(dividingBy: 100)
      if count != 0 || digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: digit))!.codePoint,
          toByteOffset: Int(count),
          as: UInt8.self
        )
        count += 1
      }
    }
    do {
      let digit: UInt16
      (digit, remaining) = remaining.quotientAndRemainder(dividingBy: 10)
      if count != 0 || digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: digit))!.codePoint,
          toByteOffset: Int(count),
          as: UInt8.self
        )
        count += 1
      }
    }
    stringBuffer.storeBytes(
      of: ASCII.decimalDigit(of: UInt8(truncatingIfNeeded: remaining))!.codePoint,
      toByteOffset: Int(count),
      as: UInt8.self
    )
    count += 1
    return count
  }

  /// Returns the number of bytes required to print the decimal representation of `number` (`1...5` bytes).
  /// This value is guaranteed to be accurate, so it may be used to ensure memory safety.
  ///
  
  internal static func lengthOfDecimalString(for number: UInt16) -> UInt8 {
    switch number {
    case 10000...UInt16.max: return 5
    case 1000..<10000: return 4
    case 100..<1000: return 3
    case 10..<100: return 2
    default /* 0..<10 */: return 1
    }
  }

  /// Parses a 16-bit unsigned integer from a decimal representation contained in the given UTF-8 code-units.
  ///
  /// If parsing fails, it means the code-units contained a character which was not a decimal digit, or that the number overflows a 16-bit integer.
  ///
   @inline(never)
  internal static func parseDecimalU16<UTF8Bytes>(
    from utf8: UTF8Bytes
  ) -> UInt16? where UTF8Bytes: Collection, UTF8Bytes.Element == UInt8 {

    var value: UInt16 = 0
    var idx = utf8.startIndex
    while idx < utf8.endIndex, let digit = ASCII(utf8[idx])?.decimalNumberValue {
      var (overflowM, overflowA) = (false, false)
      (value, overflowM) = value.multipliedReportingOverflow(by: 10)
      (value, overflowA) = value.addingReportingOverflow(UInt16(digit))
      if overflowM || overflowA {
        return nil
      }
      utf8.formIndex(after: &idx)
    }
    return idx < utf8.endIndex ? nil : value
  }

  /// Prints the hex representation of `number` to the memory location given by `stringBuffer`.
  /// A maximum of `B.bitWidth / 4` bytes will be written (e.g. 2 bytes for an 8-bit integer, 4 bytes for a 16-bit integer, etc).
  ///
  /// The hex representation is written without any leading zeroes, and in lowercase.
  ///
  /// - returns:  The number of bytes written to `stringBuffer`.
  ///
  
  internal static func writeHexString<B>(
    for number: B, to stringBuffer: UnsafeMutableRawPointer
  ) -> UInt8 where B: FixedWidthInteger & UnsignedInteger {

    var count: UInt8 = 0
    for nibbleIdx in 1..<(B.bitWidth / 4) {
      let digit = number &>> (B.bitWidth - (nibbleIdx * 4))
      if count != 0 || digit != 0 {
        stringBuffer.storeBytes(
          of: ASCII.lowercaseHexDigit(of: UInt8(truncatingIfNeeded: digit)).codePoint,
          toByteOffset: Int(count),
          as: UInt8.self
        )
        count += 1
      }
    }
    stringBuffer.storeBytes(
      of: ASCII.lowercaseHexDigit(of: UInt8(truncatingIfNeeded: number)).codePoint,
      toByteOffset: Int(count),
      as: UInt8.self
    )
    count += 1
    return count
  }
}


// --------------------------------------------
// MARK: - Misc
// --------------------------------------------


extension ASCII {

  /// If this is an uppercase alpha character, returns its lowercase counterpart. Otherwise, returns `self`.
  ///
  
  internal var lowercased: ASCII {
    guard ASCII.ranges.uppercaseAlpha.contains(self) else { return self }
    return ASCII(_unsafeUnchecked: codePoint | 0b00100000)
  }

  /// A sequence of all possible ASCII characters.
  ///
  internal static var allCharacters: AnySequence<ASCII> {
    AnySequence(
      sequence(first: ASCII.null) { character in
        ASCII(character.codePoint + 1)
      }
    )
  }
}
