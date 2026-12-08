Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691996;
	b=SMJQ7T3aJvz8BGZ+SXvcH6GEYu/UL6dJgIhsSUjRyc7pBhpNGp3ugb4IYTh3X0Qz6gsq
	 zAGBKopoUDT0VX1OSNiV2j124pfdyMZKPG01FIK3RTsGhGTk1x9Y59UXIzD6DG+lVwafk
	 D9LXpE5MD3/TwGRQnNwESksnliw49nrrSBU1Z0JSTPwhAxfqQLwnBEgcfQr3WJjhnuVsE
	 8VGPNO9LwzOsS068yI/6vJMvCUzxBxgz5TfwPwFMd0xwNZeuzdIFpn6aqM2GTaVC7OJYK
	 DV6EEQwzWh8KTn14XUz182tKExek7isN4Yz6QdskCEaEf8z+viAtglzQJ4N/BNfGS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l1Q+uuUFhUb0NrIRs0FovfMkZgEE4GVsUEqHOyygHcA=;
	b=FDrbgds4YbPvXWzGeSPmkBh6BVyMwlHmsrWlUhhkPYNa2gKHDYn583YBpibfx79kZVJn
	 9wtjVdw9tM/y3ruYrvIG9wLRWYPlp/4cwTKu6Mu9KJz4SoQSQpofbeWSHoxPygKAdpcq9
	 lfed/Gu8aU6gymaTfZwRLOyb5rkGnvPfmpSyDMW/rDyt8QbcjMaCoQyPETAr6x/gdcXpq
	 +fUO002LGr5ms5lT2wCCcF75GOvni24cleBYkcHad1xoIMhZNswN1qBkrbossTcphHVXp
	 f7thvM1m6A5UC+reRS56HDGWhzFUvbW8cG6wPC+EBoWSJBHYWD57MVNIgjQudFKk64Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5Lnjusj;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCC7606A32D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5Lnjusj
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4ad654ea104so1037722fac.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 17:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691995; x=1797296795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1Q+uuUFhUb0NrIRs0FovfMkZgEE4GVsUEqHOyygHcA=;
        b=l5LnjusjAHKcrVQ9EsCBSRTaBuXDHQ139Egu6REV5YOz+cEqsWxwEzKxdZaV/xmX5C
         n+CENEwq5LyzDmfd3yiSQkIFWoh0sV7piTVi6cxUHstJn5BXYlyR+2di0/RaJbXdtjNg
         no8fF73Vg6zm3SMTDqJdTOGTbRYJ3bm//yMZjnx+j5im8pfU2h1FH3Ynqr+zh6E92KGy
         pN2QgWH03Zbd9uxt35noZvL/kEUIH0VLj4RMwRXBRE/u0Q9lBsy2Pr2wVjPiOVXGx7du
         cqnDQcljtbYB4bGO49bnQcKThEfHYo2QHPiLDPDAfEuqa79dIXDAhkaevYBhZt3Ct1sQ
         q/zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691995; x=1797296795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1Q+uuUFhUb0NrIRs0FovfMkZgEE4GVsUEqHOyygHcA=;
        b=P/cV7u8zpeI0xACKc/LqePo5f8Nc8kBRxcsO6HHO6npJWiF2XYXtEaweOPFgWmvkvu
         UjTOfzze+kH+XqtwrrLyfg2LOmLA3h3y+xAAEu+r6esPT6iOG6tmNQzjgXHmoWSF+ECI
         fcg9qLF3loj+6/w/7lDBI3yJZmVUU8KUcqYdQ3KS1rhd25eEb4pQLZ4lS3/i7XvaCTUg
         ti13+1bnWXXLjs953iIjZmeUFmr7X0EEb3M05RVUroSEtel1cwwI1BQWELqwW+SJAL90
         Q3hIpbmzoRGwCh7d7qzWBYPQYtg2hZueWc0jVkFrZGEuyrsOB+nk0o66qFCBbV2lOJem
         gtPw==
X-Gm-Message-State: APuU4Z+Eg6IqoldJMCgPZTEnA5KcjHPH3NRsl9vDP4jnzLDAmIo540wy
	ayLSd2htB29/wbbN0opve4z7T+0g5e/H6A1JTNZ1X355ZLbwlGuCDWofsLkqK0xX
X-Gm-Gg: AZFdTZfw0txk9eRe9Ip0MPrVIkEoiw2tXcBP/hFLy8iw3ed9YYttfxgX+J95D2k1iUg
	e3q7UmUFBOm8kCAN7vzyixHmGqYdoyknmVEnaWcRC7UUalfOYthbLhR/V0eT0qaCToKIjY0w/XP
	DVKx2IExEzGMXHXGUhT9ZXzKc2TRQ0jg1SXX1qiuQEs1T7OQ0cg5NH3XRUle+cQ3qvY+hsqsbhh
	7oaE62Of76a9LWuiBcNlebwT+uojBwep5feNs0FB+Zj/HbLkLJSDsXL/OhrenCd/6o9lSZo0KYH
	SsruEMBlCIzaaVCA28bh5g/T7hPZYIR6AsEJw0MPWgYiJEDtSvm1nQ43qtBQg5+t3XFSGvzPSao
	A5zm+B70L19ejRUkeYO6G7tLTMp3QYa/BwttxLWhsptglRo4k1PYTVJ2sdqhij33VbH7qEZKGTC
	lTEpkqL73paZf4+wlN6XiMeshR3gCOQ64gzGTzbQ3bhITENZwcAPIgjBpnjeNi125IwkxOMlLJq
	QzDdKDCPJc4QTsR1W4cRoK7l/vWQ1Wf6E56pzQxk1r6IMSEN3Q3GaE88ok4KfO8hHnwLpWN7QgE
	NdPeO2rcGbemmU3oz4FMRSg=
X-Received: by 2002:a05:6870:21ca:b0:49d:c9b9:7509 with SMTP id 586e51a60fabf-4e3d5a435b3mr10288618fac.13.1796691994830;
        Mon, 07 Dec 2026 17:06:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm8452279fac.12.2026.12.07.17.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:06:34 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH v3 0/3] btrfs: don't lose fsynced data to a transaction abort
Date: Mon,  7 Dec 2026 17:05:57 -0800
Message-ID: <cover.1796691770.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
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

Fast fsync can sync a file extent item and its checksums to the tree
log while the ordered extent is still waiting to update the subvolume
tree. If the transaction aborts in between, replay can restore a file
mapping whose blocks were overwritten after fsync returned.

Patch 1 fixes an older fast fsync bug that the error path in patch 2
would otherwise make worse: an fsync that runs while another fsync's log
isn't on disk yet can skip logging and return 0, because the ordered
extents the other fsync logged are hidden from it. If an ordered extent
that fast fsync logged fails to complete, patch 2 preserves the log for
replay, and for a COW write keeps the new blocks out of the free space
cache. Patch 3 refuses NOCOW writes after a filesystem error, so they
can't overwrite logged data in place. That covers a preallocated range
the failed ordered extent left unwritten, and an extent shared by a
reflink that the cross-ref check can no longer see after an abort.

The series is based on for-next, which has Josef's "btrfs: data
integrity fixes" v3 [1]. Patch 2 describes the fast fsync prerequisites.

Changes in v3:
- New patch 1, for the problem Sashiko reported on v2 1/2 (Filipe):
  once the IOERR check returns -EIO, a concurrent fsync could skip the
  ordered extents marked logged before it. The same skip happens without
  this series while an fsync's log sync is in flight.
- Patch 2: declare disk_bytenr and disk_num_bytes in the branch that
  uses them (Filipe).
- Patch 3: add Filipe's Reviewed-by.

v2: https://lore.kernel.org/linux-btrfs/cover.1796341585.git.loemra.dev@gmail.com/
v1: https://lore.kernel.org/linux-btrfs/54da67463c57f41302f8456a8a7a1190dcb65ae2.1794266796.git.loemra.dev@gmail.com/

[1] https://lore.kernel.org/linux-btrfs/20261120-b4-btrfs-data-integrity-v3-0-4de4b91b826e@toxicpanda.com/

Leo Martins (3):
  btrfs: don't hide logged ordered extents from fsync
  btrfs: fix loss of fsynced data when ordered extent completion fails
  btrfs: refuse NOCOW writes after a filesystem error

 fs/btrfs/file.c         |   3 +-
 fs/btrfs/inode.c        | 100 ++++++++++++++++++++++++++++++++++------
 fs/btrfs/ordered-data.c |   9 ++--
 fs/btrfs/tree-log.c     |  31 +++++++++----
 4 files changed, 116 insertions(+), 27 deletions(-)


base-commit: 418f7723b545cf064fc584529710b28d1347188e
-- 
2.53.1-Meta

