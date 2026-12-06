output "buckets" {
    value = [
        for b in google_storage_bucket.this : b.name
    ]
}