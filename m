Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654299;
	b=HIjn4sqQhy0w9TXkPFqy3IzFwBZRjSMA1UsLzyzauGHXieSdt1s+8361+v8wtebjEcd4
	 QKsHUALEBMFlw+OqMPFMJHxTsQx2ZPGuS9NJ7msXAkAMbVMTU/cRqDEXznx4T7689pE+1
	 HxMvOmpnscU3DNZQuK+gL59kr0IwnsyyfyL+CXUkYQVx50GO7LSkUsnrAHOS6WEyBRR7R
	 QxEn+ZZ4VkjbVO2rdZgRDWv1/1J24/TB2DUP1VFSHPo9nkV+HShPM6hTPlUUpZFgO9E/m
	 vxPInqRGpefOnvG6Jw3yjMVaXCjPtX+WUYN+dux1UenZK2abJxSZ+yhyDsYPFs/Gn0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654299;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=vNHIsogd8QHeZAzZs6+DYE8cKI5yvOsrQaP4aULj1f8=;
	b=vN+SuSFeEZ9WWp2F1YjNP/4OrYpCQlluFHvfj+rN/rdlT0wryl66TdbgF1Dgd3irMWRg
	 mfA2c8hZUgeP08yKfq1BoDmCZkFXgtlxQRy3i+kZ/blOwEdHbmd8dXIhXDzM6H3aN49Qp
	 RKI/R84KdRLEgZLriA1b2TgbFmvt4JnNxxCtaMKzoHEk6j/j/ZLdM0q56ceDPlWI8lmWe
	 ezmgmLvQUciDoypnKVtWpgKC+0jEGFKh635UJBZzHlJHs8UafelwQh2Vt/tv2L6O0qkob
	 M0v+O+dfSRFoJjfFbeHX1oOGwf00v4E3OGQsuxTAz7Q29wtrOBOpLoFblU85RzZ+OCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=GSOgiVxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445C6606A332
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445C6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=GSOgiVxO
ARC-Seal: i=1; a=rsa-sha256; t=1796654292; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NfaEZ/5VPA/gIFtuxWUJJtSCXHwCBQz58lYqGZ4AtSQtMVAjmqNikilxvB0JkOwq0HhJgc/auMZ97p47C4IFMe1/qhnpBzTGlNljj7p8PAs3XYfJO72WYOXvjDfE6Ro7EVuQSXxEpOliWw/lyvygCcY6qKPJIyzdJuWqZHrECP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654292; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vNHIsogd8QHeZAzZs6+DYE8cKI5yvOsrQaP4aULj1f8=; 
	b=jDe6Erv9DJYt1rBFcu/VeJMcRzW1ByWtrCe1lG/dA6C/SiF+XRktHX/B/XBqLB/Ligtx2viaetjzv2hVVymhQ1eSOCJKqT7Y+vlw7Ht+CjsoSi1fBSj2GOkVuf6HWM3qknrbUZRx7DfA2QePqVnEkWc/IgwY8VpeXvfL+uPobeI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=GSOgiVxOJWrUdwD+tAvcoeup6q7vO6UlPndtMD9f2b4AjsMAi4fjqPGAFRY3XWLj2zho7uAQxVKtgLFLjNgDmXoO5AmFPSlEjfND2Qlbh7mtjiL7S9WHXVU0d44BJ+LIUd4YEdWXmL1C3M6abX3stSNIUkHIs4N5VCcdyq5LkAU=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=vNHIsogd8QHeZAzZs6+DYE8cKI5yvOsrQaP4aULj1f8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654290496381.09615449780733;
	Mon, 7 Dec 2026 06:38:10 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [RFC PATCH 1/6] btrfs: size replacement I/O for the stripes on the source device
Date: Mon,  7 Dec 2026 22:37:58 +0800
Message-ID: <6674b2f75f3b52fc4015868e1870f53cad4a07ac.1796633338.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <linux-cover.1796633338.git.me@linux.beauty>
References: <linux-cover.1796633338.git.me@linux.beauty>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

A write to a chunk can map several stripes to the device being
replaced. Reserve a target slot for each such stripe in the chunk map.
This handles same-device mirror profiles with more than two copies and
avoids a fixed upper bound in the mapping path.

For a read-mirror lookup, collect the lowest physical address on the
replacement device directly. Writes continue to reach every matching
physical offset.

Tested in a KVM guest.

Signed-off-by: Li Chen <me@linux.beauty>
---
 fs/btrfs/volumes.c | 48 +++++++++++++---------------------------------
 fs/btrfs/volumes.h |  2 +-
 2 files changed, 14 insertions(+), 36 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 88a337e3d38e7..29e3cdb8421d1 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7010,6 +7010,12 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
 		if (old->dev->devid != srcdev_devid)
 			continue;
 
+		/* Report the lowest physical address on the replacement device. */
+		if (io_geom->op == BTRFS_MAP_GET_READ_MIRRORS && nr_extra_stripes) {
+			new = &bioc->stripes[num_stripes];
+			new->physical = min(new->physical, old->physical);
+			continue;
+		}
 		new->physical = old->physical;
 		new->dev = dev_replace->tgtdev;
 		if (bioc->map_type & BTRFS_BLOCK_GROUP_RAID56_MASK)
@@ -7017,32 +7023,6 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
 		nr_extra_stripes++;
 	}
 
-	/* We can only have at most 2 extra nr_stripes (for DUP). */
-	ASSERT(nr_extra_stripes <= 2, "nr_extra_stripes=%d", nr_extra_stripes);
-	/*
-	 * For GET_READ_MIRRORS, we can only return at most 1 extra stripe for
-	 * replace.
-	 * If we have 2 extra stripes, only choose the one with smaller physical.
-	 */
-	if (io_geom->op == BTRFS_MAP_GET_READ_MIRRORS && nr_extra_stripes == 2) {
-		struct btrfs_io_stripe *first = &bioc->stripes[num_stripes];
-		struct btrfs_io_stripe *second = &bioc->stripes[num_stripes + 1];
-
-		/* Only DUP can have two extra stripes. */
-		ASSERT(bioc->map_type & BTRFS_BLOCK_GROUP_DUP,
-		       "map_type=%llu", bioc->map_type);
-
-		/*
-		 * Swap the last stripe stripes and reduce @nr_extra_stripes.
-		 * The extra stripe would still be there, but won't be accessed.
-		 */
-		if (first->physical > second->physical) {
-			swap(second->physical, first->physical);
-			swap(second->dev, first->dev);
-			nr_extra_stripes--;
-		}
-	}
-
 	io_geom->num_stripes = num_stripes + nr_extra_stripes;
 	io_geom->max_errors = max_errors + nr_extra_stripes;
 	bioc->replace_nr_stripes = nr_extra_stripes;
@@ -7430,15 +7410,13 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 
 	num_alloc_stripes = io_geom.num_stripes;
 	if (dev_replace_is_ongoing && dev_replace->tgtdev != NULL &&
-	    op != BTRFS_MAP_READ)
-		/*
-		 * For replace case, we need to add extra stripes for extra
-		 * duplicated stripes.
-		 *
-		 * For both WRITE and GET_READ_MIRRORS, we may have at most
-		 * 2 more stripes (DUP types, otherwise 1).
-		 */
-		num_alloc_stripes += 2;
+	    op != BTRFS_MAP_READ) {
+		/* Same-device mirrors can all need replacement stripes. */
+		for (int i = 0; i < map->num_stripes; i++) {
+			if (map->stripes[i].dev->devid == dev_replace->srcdev->devid)
+				num_alloc_stripes++;
+		}
+	}
 
 	/*
 	 * If this I/O maps to a single device, try to return the device and
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271e8..03ebcbb7191f8 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -572,7 +572,7 @@ struct btrfs_io_context {
 	 *				   The duplicated stripe index would be
 	 *				   (@num_stripes - 1).
 	 *
-	 * Note, that we can still have cases replace_nr_stripes = 2 for DUP.
+	 * Same-device mirrors can have more than one replacement stripe.
 	 * In that case, all stripes share the same content, thus we don't
 	 * need to bother @replace_stripe_src value at all.
 	 */
