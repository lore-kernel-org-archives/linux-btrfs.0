Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576830;
	b=2GEWsY7sqpVZ8HyrZXS2Gmu3US6JzV+6WB8bUAyZzrQqWOqwHRN26+8LQ9heh8P6l9EV
	 JFydKNWtpDxvSCY40GZGr0jR0HUkkF5Zbw08ZwJxrGjxZkP6PvOlFuJKRTmAVm8qQ/gC+
	 rIuQ95j4HB5FE7vRzNzVT0YVcb1Jy8AJzpiPF80cjoVBp3tMF0hURPSczq232bBAz3Tkk
	 lhUnmUMcXPY3bFK/bQvyd8/zKiy0UfcD2wW94HS7N6E6N0jLgcdf9hN+zvjdKmDDTmcs9
	 w97RIE7YvpvXDq76rJi/JvZiyMGU7UqYVRcnrgt76lymLEtCDECo6P4AYvt2MOfc5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBmgobMdgBHuaF5eAWkII7mS97cPANS36PMHQtOrg5g=;
	b=yGy2qZHy0rc6VyoBItZdgpzH+MWoMP62MFl4XpIf3jECL7r21y54m0LwYVTUFGK7KwQJ
	 83Ladxi7YatHWaZMVa/jD93Dv4FcEzZoFVGupB7fddon631ry74I3xFUppgovA4glvmiv
	 coaiPTk3W/4kb7ZzHU6uRBnMaevJAnSbjrQov8iQHTveU/PNYOZ+c3DjdhpRIIkte7NHl
	 wtyrVTSbjqVuIcIYnVDgNNDmEPwGnWnQaOvmrYCHEC10+CPuBQm1SNYGn9RAb6lRxxLw3
	 iAh21FBf9NEoJosrrVp4B2GwPuxIAUCfDBYHjJ1nvLx8bI1H+n5D0hbDru03c42HxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjJnhWmm;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3345A606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 06:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3345A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjJnhWmm
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd7870927so896108b3a.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576828; x=1798181628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBmgobMdgBHuaF5eAWkII7mS97cPANS36PMHQtOrg5g=;
        b=UjJnhWmmSgwhbc0GnwPZkfaSZqPzxsQV5ZRmmmBq7CSbNgk79VFiua+pYlcRGe4Pev
         6nlULf+nj8aGVJ6+1vYUfjesZaD25A5Q1DS31j0RSY8j7xfGP92icTkTPZ2jaNiX4CLw
         FQIQtf6o733yrqcwlVjSkRcJi5xN5C/83Djq8MdEAdsZBbKoUk5rqveE40JdS7+5agkx
         Sr0vAdHPixxclCp1pqXuDPk/urbFkQePY+SDTfhPTR7MdMM8xfawrZv2l2b/8+w2yOnC
         3qXPEA0jQibvQ3w7EYmPUzra4v6M+MH7p/rZ0WF7Pn9S1NEaPnPxWc2DF3qzosUveas8
         Njig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576828; x=1798181628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBmgobMdgBHuaF5eAWkII7mS97cPANS36PMHQtOrg5g=;
        b=vycMYsdgzH/9SSdjJm+s8Xn4Bfr5PMIMhjH5yI9E7KdNuVwKUtbfdXmvL9Ot9wjZXH
         rWLmtF2H+tJFkwyeoLbakDUyd888dyyVyj7lk7Tyvtmyt9bWNqT3CGVcl6KYoAYH0Y4d
         yRRxfpsJJQNgFqyYyEqzCRVXSgM8JXkyvNpiwMb/9qYu3CcrZr//i/4tqqXsLndjH/CZ
         1U61H0HBoIcja9E1XNCqF3NqnY8cQlVcha5x8LC6kUcjQtoCf1W5SEOKBYwlHDk6Q2Km
         O6eGvgRuseMdf8njK+xxKXBj45xIuH4boJnTFyTIcNr8fZSABdfgoqGMuuAdhHCHy1bU
         1itQ==
X-Gm-Message-State: AB4q+uFRoYAVFzoXZJdNolSk7CQi/nH2+faiiFPJrh1h3iYVEZrK5y4N
	FGBCuYsMvyMS95ULmgVPxXcT3UUmLDMI1tQMnDUfyl57Ipg+3P3ADMo8g6i2kH0V
X-Gm-Gg: AZFdTZfpP3b8XD64yGv6qxM7s980UbMFETqObquF2vH4XwF4I+6dELQEjjBnHU8sL6J
	aVH8PBmMepuXUunBoUAiceuinZGAzlvsbXITTJgwYk7Behk2un0CVno3m8hi2y2yh7ThCvQvJdL
	U2MNCH+iANk4MS+zOCsezJq+hp1CUjcD4WHEgHtH60X66RhvChlR3PnSsVEUrNjnT7KRDTx5pdp
	dTPsf7A/uHwOFIhRhkpp3HP295ALH7tGGcZpN2RUWuFVlPgM5f54n7ltMmoNJ5u0HLfbZIsK8ca
	oP1kpkOTZFDz3SeyBYu0J+rzFmfA/VvsvDbGxI/0NMy5TBBlbh91thOVKpNtXlcA+3n7VSrozZI
	3bHIVgpiTfFQGWxUEafHAjLImLrVWCceLmPJvbj8QE6/Cvbct8CvcbceCWs4Vzski/z82N0I1jY
	ldCym9rEqdeASFWiO1yb9YFud+Qcd5XKDgP42gbTLa8qwM1kzl2PV6Yu9UAQwKeBbx7cCjP4vcj
	QVS7dNmrRo+VpXO+U5psTZaZHJvUyQFYoO4j0B+UtmNCaPcBdfDl/tl6StNIL5xLRTvA2GD5DxV
	6aiB84HnAZTNxpdDeQUm1FbKRguJlrBAMlM0pl+fGcerv143YvqmLSVFKA==
X-Received: by 2002:a05:6a00:94d3:b0:8e0:cde3:fa5b with SMTP id d2e1a72fcca58-8f22c59e0c6mr1078383b3a.21.1797576828390;
        Thu, 17 Dec 2026 22:53:48 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8f237b3cd7fsm457576b3a.37.2026.12.17.22.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:53:47 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 5/5] btrfs: retag block groups in place in btrfs_discard_check_filter()
Date: Fri, 18 Dec 2026 11:53:06 +0500
Message-ID: <20261218065306.947057-6-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
References: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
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

btrfs_discard_check_filter() moves a block group to the list for a
larger filter with remove_from_discard_list() followed by
add_to_discard_list(). If discard stops in between,
add_to_discard_list() fails after the discard-list reference was
already dropped, and the group ends up on no list. The
btrfs_discard_queue_work() call that follows in __btrfs_add_free_space()
fails for the same reason and can't bring it back.

Set the new index, reset the eligible time and state as before, and
move the group to the new filter list under discard_ctl->lock without
dropping its discard-list reference. If discard can't run, leave it on
its current list for cleanup's purge to find. That also keeps
discard_ctl->block_group set while the worker holds its reference, so
btrfs_discard_cancel_work() still waits for the worker.

Fixes: 7fe6d45e4009 ("btrfs: have multiple discard lists")
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/discard.c | 45 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/discard.c b/fs/btrfs/discard.c
index c60e3b867a8f..ff2e37ae6862 100644
--- a/fs/btrfs/discard.c
+++ b/fs/btrfs/discard.c
@@ -326,6 +326,7 @@ void btrfs_discard_check_filter(struct btrfs_block_group *block_group,
 				u64 bytes)
 {
 	struct btrfs_discard_ctl *discard_ctl;
+	int i;
 
 	if (!block_group ||
 	    !btrfs_test_opt(block_group->fs_info, DISCARD_ASYNC))
@@ -333,21 +334,43 @@ void btrfs_discard_check_filter(struct btrfs_block_group *block_group,
 
 	discard_ctl = &block_group->fs_info->discard_ctl;
 
-	if (block_group->discard_index > BTRFS_DISCARD_INDEX_START &&
-	    bytes >= discard_minlen[block_group->discard_index - 1]) {
-		int i;
+	if (!btrfs_is_block_group_data_only(block_group) ||
+	    block_group->discard_index <= BTRFS_DISCARD_INDEX_START ||
+	    bytes < discard_minlen[block_group->discard_index - 1])
+		return;
 
-		remove_from_discard_list(discard_ctl, block_group);
+	spin_lock(&discard_ctl->lock);
 
-		for (i = BTRFS_DISCARD_INDEX_START; i < BTRFS_NR_DISCARD_LISTS;
-		     i++) {
-			if (bytes >= discard_minlen[i]) {
-				block_group->discard_index = i;
-				add_to_discard_list(discard_ctl, block_group);
-				break;
-			}
+	/*
+	 * If discard cannot run, leave the block group on its current list so
+	 * that cleanup's purge still sees it. Removing it from the list first
+	 * could drop the discard-list reference without adding it back.
+	 */
+	if (!btrfs_run_discard_work(discard_ctl)) {
+		spin_unlock(&discard_ctl->lock);
+		return;
+	}
+
+	for (i = BTRFS_DISCARD_INDEX_START; i < BTRFS_NR_DISCARD_LISTS; i++) {
+		if (bytes >= discard_minlen[i]) {
+			/*
+			 * Retag the block group in place, keeping its list
+			 * membership and discard-list reference.
+			 */
+			block_group->discard_index = i;
+			block_group->discard_eligible_time =
+				ktime_get_ns() + BTRFS_DISCARD_DELAY;
+			block_group->discard_state = BTRFS_DISCARD_RESET_CURSOR;
+			if (list_empty(&block_group->discard_list))
+				btrfs_get_block_group(block_group);
+			list_move_tail(&block_group->discard_list,
+				       get_discard_list(discard_ctl,
+							block_group));
+			break;
 		}
 	}
+
+	spin_unlock(&discard_ctl->lock);
 }
 
 /*
-- 
2.47.3

