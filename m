Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192071;
	b=IFOhmJKi6bTxrjvPvpggNIyRwBgiTzH49okDIrh7CACiC+ZZGPeqe8uKSGwpV9/0fhz1
	 Wxo5RjTMXMJuNFOboyLFu8bwmQ8a+F/G5Sr+pPjZHc6MI9FYjewrFj7ohss7Dn3MidnO2
	 KczGJ9B1pB4XzdXiHb9Pu6zYHd+JJVF93SR/FtRFr10h73cRybzdiRwYtRw9887WT+pt4
	 HTyzSJUfCjpV8tgTbEQg0EXmC5rONmHYLHv8v76zqG4lK5S9YBQDQWJK2fNilMx6aguum
	 oBct0+9Z78u7k7ixi4riD3B/wFLKnJVZUj/ElyD+cUNDqidt+07aeqRnWlwkDGvGgPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xF55epodrH244DtGTR/bj7mGNGqxxn/3vXbEKVfHMPY=;
	b=RyCWwUkHqU6CgDsmpPPjjMPQ1bivYKlM4of9C26l/kj6fD4/V6qa+Jtncm9krXB1dYIG
	 juTwfs38UKp9L7gFIxe4f/z53U1ERPCjbPwal6ZvZ26REkfJ8GQG5VjQyE/PdKVgo63gM
	 9gv15uovcfuYBGgRMNJCQUiysBHTjbd7YHjzP8zPlA1VNKjmvfAfXIMdvCxqdMDYUCkco
	 +V7/+UDnez02QYqf1Px2ZnZ/nB9HfuqF1B172ihwWpC0QpidFy2aJtLR2VMH7qDC7cmyJ
	 4BozCzQQtX2dQkOIZE2rh+o1waEna6GSdss+d9sQ7h5ucu+Tt3nvSQUIh8L2aA1s0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZSKkbNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35E6606A31A;
	Fri, 25 Dec 2026 09:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZSKkbNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F711F000D9;
	Fri, 25 Dec 2026 09:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192071;
	bh=xF55epodrH244DtGTR/bj7mGNGqxxn/3vXbEKVfHMPY=;
	h=From:To:Cc:Subject:Date;
	b=FZSKkbNnG87GVfxqDCVGCp4Bk7HS6UFVIMWvi4vPD2ut8KgKXYCkXcWOFhqQgpMGz
	 xB0JsLrpklSJk8t2tJ4ElTyXb/FoLelD9GsEIQEzbFVGCUWTCBLUhXRhHWXXGwcf+1
	 ylcLXKQtYUn59Vg+8lbuIf7Q90vTgainm7jGhvSHj+7d40gTPfOXOy4tGjJAwXQ8dr
	 V2pX5X1ZgQzqifeq+woHkIyXfbBTUCTYRFj00Y/cnTpiRzZcS+/IX8QIWuJED8LTML
	 MzYBjA9yA0RT6CR90zff4z6otLvSgJ073HZW2dUh0vEzKFRFvLyuR5L99ITERytgYo
	 PgnIj80u6UzyA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org
Subject: [PATCH] generic/747: recover from ENOSPC on unallocatable free space
Date: Fri, 25 Dec 2026 17:47:48 +0800
Message-ID: <20261225094748.1582964-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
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

The test uses statfs as a heuristic water level: while used <95% it
creates files, otherwise it deletes.  Near the boundary the reported
free space can exceed what is actually allocatable: on btrfs the
buffered writeback backlog (reserved but unwritten space) is
invisible to statfs, so a single file can cross the remaining data
space and get ENOSPC while statfs still reports hundreds of MB free
(e.g. f_bavail 517M with a 388M backlog and a 235M file).  The test
then aborts; on btrfs this reproduces reliably (10/10 at the 8G
scratch size), while ext4 and xfs pass because their statfs accounts
for pending reservations.

On ENOSPC only, remove the partial file, free one file and sync (via
_delete_random_file, which drains the writeback backlog and commits
the transaction to release extents), and retry the write, at most 10
times; any other error, or persistent ENOSPC, remains fatal, so real
space-accounting bugs are still caught.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 tests/generic/747 | 36 +++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

Hi,

I'm not sure this is the best solution, though it's the best I can come
up with for now. If anyone has a better idea, please feel free to share.

From a quick look (as above and below), this doesn't seem to be a btrfs
bug, so I chose to fix it on the xfstests side. Corrections are welcome
if the btrfs folks think otherwise.

* Verified with ./check -i 10 generic/747 on btrfs (10/10 pass) and
  single runs on ext4 and xfs (pass).
* Measured at the failing creates on the 8G btrfs scratch, four
  consecutive failures, decision time vs ENOSPC moment:

    decision-time:                  actually free data space
    f_bavail  backlog  file         (btrfs fi usage -b)
    557M     419M     154M          545M
    517M     388M     235M          517M
    624M     465M     225M          612M
    493M     392M     202M          493M

  Each failure happens exactly when backlog + file crosses the free
  data space, while f_bavail still reports roughly that space: it
  cannot see the reserved-but-unwritten backlog, and may also include
  a few MB of unallocated device space via
  btrfs_calc_avail_data_space().
* At the ENOSPC moment f_bavail is 0 and df shows 100% (the data
  chunks are full), while f_bfree still reads ~500M -- the free space
  inside the metadata chunks, which is correctly not part of
  f_bavail.  The kernel's ENOSPC is therefore genuine, not a btrfs
  accounting bug.

Thanks,
Zorro

diff --git a/tests/generic/747 b/tests/generic/747
index 44834186..3bce1311 100755
--- a/tests/generic/747
+++ b/tests/generic/747
@@ -33,13 +33,35 @@ _create_file() {
 	local file_sz=$2
 	local dd_extra=$3
 
-	POSIXLY_CORRECT=yes dd if=/dev/zero of=${file_name} \
-		bs=${bs} count=$(( $file_sz / ${bs} )) \
-		status=none $dd_extra  2>&1
+	local out
+	local retries=0
+
+	while true; do
+		out=$(POSIXLY_CORRECT=yes dd if=/dev/zero of=${file_name} \
+			bs=${bs} count=$(( $file_sz / ${bs} )) \
+			status=none $dd_extra 2>&1)
+		[ $? -eq 0 ] && return
+
+		echo "$out" >>$seqres.full
+
+		# Only recover from ENOSPC: statfs can lag behind buffered
+		# writes (on btrfs, pending writeback reservations are
+		# invisible to f_bavail), so a write may hit ENOSPC before
+		# the fill threshold is seen.  Free a file and sync, then
+		# retry a bounded number of times; any other error, or
+		# persistent ENOSPC, is fatal.
+		if ! echo "$out" | grep -q "No space left on device"; then
+			break
+		fi
+		if [ $retries -ge 10 ]; then
+			break
+		fi
+		retries=$(($retries + 1))
+		rm -f $file_name
+		_delete_random_file
+	done
 
-	if [ $? -ne 0 ]; then
-		_fail "Failed writing $file_name"
-	fi
+	_fail "Failed writing $file_name"
 }
 
 _total_M() {
@@ -56,7 +78,7 @@ _used_percent() {
 
 _delete_random_file() {
 	local to_delete=$(find ${SCRATCH_MNT} -type f | shuf | head -1)
-	rm $to_delete
+	[ -n "$to_delete" ] && rm $to_delete
 	_scratch_sync
 }
 
-- 
2.52.1

