Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181384;
	b=EvIcpRU+fEbAI234ltf9FoVKc25PKSvplPtz18O+EZl7gcBrT/rFaMeLcm/B7m31ofHa
	 uDijiviWgQWxcu/AEYZuastp7A6IA0YXxoa1ZQNDRb4ekO0+gU+evEbdSCsyUMDvWRyCL
	 I8l5xXwXnxKNrxflavLWYOvzrny/54BoTyLl4d7xbsukVWXUERQtNjepdUvCaT2yHAf2T
	 VaCDpAnmlfSQNUxJl+uIreQ6N5tXD6MRThglKLL5jZc1KT9caUwFsGo/yvgueFuta8WgS
	 Icts09ngjOSP/wNOJ5rVfMH2Uql83wx6NM4zs5MU6dOhVLRBn/I5j59pZ6VSW+1esEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bL9TzBSFT2o9jTf8bwhOz6J81ytTkGHbavJEjtoeXBM=;
	b=J7zqHAiJz23uYSTRzfdPVobbmWq2eKhTxuJXSXkDQww2WiLg8XN8InSU2GFJXUHRgCEp
	 Z6FYA6CCtS+ov1BXPAgKYyuPgacZaoD9dWi36gDbFRlt2fZoXua4xd23+jnQj7T9GvZfj
	 tYLA7qklVr3b/4lS5CpadrFPrZ/GI8vySZ/tyl3xDgJ80tJI+aE18pPScrdaBJtAS5rPY
	 uvApr63jQ07VODVWYztoBB9hb2DKmIolLFXA5xuLyq5IevbWKhyC/aGSXe2tEpVNrcNg7
	 72P1JsqMNRBuc8ODBR4ngB03BGe3agliRpFaPQLgYlAuRyaP6Xkeu/Rk0ZqpsEK0AcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKpkwVoY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A1B606A68A
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A1B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKpkwVoY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2240636f8f.3
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 19:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181383; x=1796786183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL9TzBSFT2o9jTf8bwhOz6J81ytTkGHbavJEjtoeXBM=;
        b=oKpkwVoYeYjbZ7QuCPpIW0/3VSnI5flq7wpWBy4j4+RvAD+zDcZEG4VzFp8pnTgWeJ
         xhfwlc9xt4zYUrTxuLNeSjrXOaZ6QhskblN8ACw0ys0pPJo9/Imyvt7jdFJAbSB8MWuL
         /F4Qyg5tiNPx6m21knSQ8bAebXP4B2NpneIWPrYJ1UWGlac+OExHcaS4nBIGn4o7wJ9g
         CCoh1wSC5Z8GT7EauP2s2/YfEkYUMFjFuwhrD2YgHG/dnrUgSAW3Pzqfid26m+ObBe9l
         Iso/4PQ+I923xzAGVhpJetQma5/r9a6PZ3q7gPxMbfH8Y6eU8sJ2rCP+z/JHZINjbe9o
         JxuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181383; x=1796786183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL9TzBSFT2o9jTf8bwhOz6J81ytTkGHbavJEjtoeXBM=;
        b=a5aSVfVlEggTjLD1va8kFyNjxTfGGyFxAkj4viXKZsrC8UYx2hQNx6Ca35fSQSxcJZ
         MO+LSv0hOFy6rGYpzW0ftpNjYqMcF+1wwtc900KV7YfSCxnXHaFkP4+LryL+k74vIghg
         E0GKd72fYyBCgLNsuSxZgFQQinkXnq6m89ZhjSyY+2BKgER1Zc467mYMrPdS6Yr/Mx8V
         uESAGkOXp35jCnuLntLjWa4aiJ+BJ6PouIWbtz2F9Cj9HXH4SOOav5tA8rEd7Ly7DU2f
         DjC/EKgyiKQbkAYQngri77edio+3gynzeERmUAUCQr3t+EDEre3U//qYj29OexMlzvSf
         CTpQ==
X-Forwarded-Encrypted: i=1; AL+hErEjJj9mlISAyYxN1DRSYm0sYIkrALpMXYAbQ0X+lEcudFoPiriTz4C0CGKN1tt90V81v/bfi96pdU+pGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+S9X6QT19TyXSmNhhSjKww4mcebRsNul7L3vqm7YrhYqlwxb5+
	uyEAvbISuRb3kasCbVcZseaqPgGjfcKKCt4/80TocYzoM3DhIi8GXFNv
X-Gm-Gg: AZFdTZeSj8PCE3SAVX0m6UexodieotkOx4D2T/aQxy28Is9C0mPhUgdTqWOJzKFKsY3
	Jqqhs0p+uJQ0JYLPU7WOcENIUrQgQ7OCwjACpiJQsJJyF6RSUV0anAAnJKWs1XXVdK9ubcX4ddG
	rjHmEv9ytoGo+lCEImkgMwfBAIhFCNQVNDwCV1f/BWrxYG+aYk3xJ6y5mluZGcJ0VODvIBdY0mR
	L2kZyReVGV1UKN1YS7bmd2nQBVQb+x4W2prjVO1cja2Fgaj8REoocb5YZHLxjE9azIo/gKOQnRQ
	SLTdTyfPzdyRr0G0gGmD74/AlqhqeIkzViB434O7PbPw7nePvyxtx4xCVQdAE7Ab4ncllN023Ju
	cQOy2rz3IWLhtg2nA4x9vt7WQahrPtmHdD8YflkPMmTTHlbnJj19ylAT/+wFqlZg9pmPq6lhKew
	cdPk0SA5DXO92g2FIxzMF02J1rlRtUjWWQz4fgZcanKYct5rvjzlK1QJl7JhpImjbuyoUeLJ3RH
	Cze4ChgALg8wwpcEQjeFEmHm9Md094Idrj1PvGUEh64xM1wojI1LJqPkeXVAW4w43lJm+NPpqLu
	yAHofPl4B8LARWmcx1Jb4odee48cbGGH3TM9ig==
X-Received: by 2002:a05:6000:2282:b0:4a7:bde4:4d15 with SMTP id ffacd0b85a97d-4abb71cbb96mr74149673f8f.33.1796181382868;
        Tue, 01 Dec 2026 19:16:22 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:22 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [RFC PATCH v2 16/22] btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
Date: Wed,  2 Dec 2026 03:15:19 +0000
Message-ID: <20261202031533.1665444-17-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE and PAGE_SHIFT are
not compile-time constants.

Check BTRFS_MAX_FOLIO_SIZE against PAGE_SIZE_MAX in the static_assert so
that it holds for every supported page size. In index_one_bio(), use
min_t(u32, ...) to compare sectorsize_bits with PAGE_SHIFT, because
PAGE_SHIFT is a variable of a different type and min() would not accept
the mix.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/btrfs/fs.h     | 2 +-
 fs/btrfs/raid56.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index 2dd167c32d61..892626ab6d0f 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -56,7 +56,7 @@ struct btrfs_space_info;
 
 /* The maximum folio size btrfs supports. */
 #define BTRFS_MAX_FOLIO_SIZE	(SZ_2M)
-static_assert(BTRFS_MAX_FOLIO_SIZE > PAGE_SIZE);
+static_assert(BTRFS_MAX_FOLIO_SIZE > PAGE_SIZE_MAX);
 
 /*
  * The maximum number of blocks a huge folio can support.
diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 5ec31299f1c3..f614877316fb 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -1289,7 +1289,7 @@ static void index_one_bio(struct btrfs_raid_bio *rbio, struct bio *bio)
 {
 	struct btrfs_fs_info *fs_info = rbio->bioc->fs_info;
 	const u32 step = min(fs_info->sectorsize, PAGE_SIZE);
-	const u32 step_bits = min(fs_info->sectorsize_bits, PAGE_SHIFT);
+	const u32 step_bits = min_t(u32, fs_info->sectorsize_bits, PAGE_SHIFT);
 	struct bvec_iter iter = bio->bi_iter;
 	phys_addr_t paddr;
 	u32 offset = (bio->bi_iter.bi_sector << SECTOR_SHIFT) -
