terraform {
  backend "s3" {
    bucket = "orbital-tf-state"
    key    = "state.tfstate"
    region = "ap-south-1"
  }
}
