terraform {
  backend "s3" {
    bucket = "terraform-state-bv-2026"     # your state bucket
    key    = "terraform/state.tfstate"
    region = "ap-south-1"
  }
}
