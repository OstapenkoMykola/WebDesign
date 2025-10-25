require "shrine"

class CoverUploader < Shrine
  plugin :processing
  plugin :validation_helpers
  plugin :determine_mime_type

 end
