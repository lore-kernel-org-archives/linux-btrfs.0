Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293932;
	b=ygGSadCH6xqHuGssZ+hIe1Hf1zgANL+nXf2Qtu5SKbeywFISZ0AtTzIu/829eP05V6Hn
	 wW1OHaWjLJb0/WVpAinRETe3QLkAd4mOuufPkYviz3m3atpCYyvbRcsct0NU7iDJv9Knx
	 yObO4UIkgFLXuzuFcuX+Iw4weCLf+mzpKgrOoFwheI03fwMZrS4XdCRVdPaGzjBoi1bbl
	 XSxZhzzzRXjaVnT7hOmEFRb9IC3nfJTQAH73XDjOlWNioUahZftHZT2yVUE0HGmo0ORgZ
	 UHyFM4hvnrD2QO6fhr45U2EEeUH/bdg6aEXT9/iZk/Qhxmrgd9J3pzMgCB2yA5OwxIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293932;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vz1tDS28ewbbKybtIpbdJTBwK6/QD1f9KKZ6F1L/dyo=;
	b=i+VELl7mC3yOpIF+l9H4mHeX2AfC54Ulv2aWrFnV66h9H+2Y4etD+WfbtDwrS1zXehAP
	 5p71FmL9jp+skZcRnDl+IgENTZWK9pAjQTDe634nSXKr5TGsjOC77gRdyNWreU+3PB7sF
	 EvgH8qFL/rZdDw69TAARcNr9hDcXUkDzVMfkjc4MiE5C60MYeqolerCsAGueEHjdl5fJd
	 2gc/a18RwpAWT6Gd0uyNN4iIPR+iuPXFgOsR9LniXUEYxr/jKod/FVKgvPgGqlbZYMqxO
	 O6GeyypymSd+Uww21iChbrTluik3qDYyeVai/rdRT8uGTEs12fMjhPq+KY3eLwR2wjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEMnv5jo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D8C606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEMnv5jo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796293931;
	b=VWOaJfb90sbP6MdnW6xLydx2/vk/5c8Av+hS2dGkc+K40+CiyYf/Qmc9jmjXcfSf18ei
	 xMAQQGya1gkyGDoB183PsjLhJDSesHRFXtLjtDVDlCDzC/A22WUl5hKIsAnqq0zFannQv
	 oQc96IxQ4/harfXXE/P/qnwdGTYrkSk9MLaiIPmPCl0qSmQENfzQ0GdW5BYuSs8+XlJLC
	 aNFl/yktW0EWVDWw24W5E90ylvcikuHUQt8AFU8nWvJ1Ys3jSBeKKomDhKoO43JLwA/rt
	 aBjDBZpwC6R3+276PtBuSc5NglAdO9W+tdJSYtp/HHgixgpaPz09Bdx54K8tMZOLvXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796293931;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vz1tDS28ewbbKybtIpbdJTBwK6/QD1f9KKZ6F1L/dyo=;
	b=Bg1KpVKpJRLaeXEy8tYdM5gLyw76ofVEuwb6yktFWR7/flLoA6+qnZq8EITXHqAMQ9ie
	 AllMRj8YcqgFX+cP+YzcwfyRmQLcdYgx85wZt9t7cqMJzKwnluUjZR1lu8AhLGvOSkViu
	 NQGO15/WznF/NuMv/wBK1pCiNwLCvQVoI1mOg17FU7bXiEzAEMkCUFTUVKIXq4IpNjR6j
	 MmkTGn/w1cXtxP2lSmQs+2ScZa8WrummFLNpfiXG4mSeOokDcEhkKEdXG+Mf9k3eO5IU7
	 0lTDcaCmSmHWC14bzXkUKdHd6umFsPJi0FYOdbV6VJYD6lYtn1eAYcU5D1ST3fNVlRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A1561F000C1;
	Thu,  3 Dec 2026 10:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796293931;
	bh=vz1tDS28ewbbKybtIpbdJTBwK6/QD1f9KKZ6F1L/dyo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IEMnv5joq7+K51598jomLT4pyU/Bzu/YMFWKdofSUMcULmxal3d4tI/1ykvQLsDrv
	 4R8HLHq6lUaVgyPZ4Zl/OoWzpJg3fp962fsqXT3CFnpDcZKABK0J4fjGTnvgyVAXF5
	 BS7oXeiNWo6abmlebS/83UiwXoV5/V4YdiX/uShS1fxwGAfC+TfjWYEKa0uuAStH+C
	 FT/EJVEjRVGedTWkR5TSXF5gZZj2jrWcLFZS/iTDluSbICgLdI5bWD/jfU6hhmC63z
	 DDfNIYuUNlqYhnuMuZTaUWrbkagJ9xj1MajCqfg0LWojBl6NDRPeMwcEx0khHiK5Hd
	 RCTmevUNuVuyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 721DE4F8F7;
	Thu,  3 Dec 2026 10:32:10 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 04:32:10 -0600
Subject: [PATCH] btrfs: don't inflate the search ioctl buffer size before a
 retry
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-kbug-l1232-v1-1-42bd36fd45e1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAClFEWsC/yXMTQ5AMBBA4avIrDXR8RtXEQtlyiBIqyIRd1csv
 8V7F1gyTBbK4AJDB1teFw8ZBtAOzdKT4M4bMMJMYhSLSblezBJjFI1OujwtlNJZDj7YDGk+v1l
 V/7ZOjdTu7wHu+wExFP4kbgAAAA==
X-Change-ID: 20261203-kbug-l1232-af4d758bbf67
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Filipe Manana <fdmanana@suse.com>, linux-btrfs@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293930; l=3451;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=Qhs1ThmHy4Gxh7ufyWT0JedPa0SOGpyu6SkBV89z9uI=;
 b=5pblQqiMTlOchPJl6rm73Tje1q3gn4YO4r5hku11n8g5eYs30izOzAa46mLVp+J4E9hSTbUmw
 yTSdfl6ukTLCUPh7M4gc/wEmkUnedrWnANWuW+4H2ef6g2VYo8AkCXM
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

When the first matching item does not fit in the user buffer,
copy_to_sk() stores the needed size in *buf_size, clears item_len, and
sets ret to -EOVERFLOW. It then copies a header with a zero length to
user space. *buf_size also holds the size of the user buffer.
copy_to_sk() uses it for its size checks, and search_ioctl() uses it
for the fault-in.

If copying that header with copy_to_user_nofault() fails, copy_to_sk()
returns 0 so search_ioctl() faults the buffer in and searches again.
But *buf_size keeps the needed size. search_ioctl() then faults in that
larger range. In the next copy_to_sk() call, the item passes the size
check and is copied in full. The ioctl writes past the buffer the
caller passed in (buf_size for BTRFS_IOC_TREE_SEARCH_V2, and the fixed
size args structure for BTRFS_IOC_TREE_SEARCH). It returns success
instead of -EOVERFLOW or the empty header. If the memory after the
buffer is not writable, it returns -EFAULT instead.

The header copy can fault after the fault-in when the page is
reclaimed, zapped, or write-protected in between. For example, another
thread can do this with madvise(MADV_DONTNEED) or fork(). Both ioctls
need CAP_SYS_ADMIN, and only the caller's own memory is written.

Store the needed size in *buf_size only when returning -EOVERFLOW,
after the header is copied. That way, a retry uses the buffer size the
caller passed in.

Found by a static analysis tool.

Fixes: a48b73eca4ce ("btrfs: fix potential deadlock in the search ioctl")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Runtime-tested on x86_64 in QEMU (defconfig plus btrfs, no KASAN) on
7bf28227ce75: a root program searches for one 8038-byte xattr item with
buf_size 4096 while a second thread calls madvise(MADV_DONTNEED) on the
buffer page, or fork(), in a loop.

Before: with either madvise or fork in the second thread, some calls
returned 0 and wrote 3974 bytes past buf_size; same for the v1 ioctl.
With the memory after the buffer unmapped, some calls failed with
EFAULT instead.
After: neither happened.

A single-threaded caller on a swapping guest did not hit it. fstests
was not run. No Cc: stable: the caller needs CAP_SYS_ADMIN and only its
own memory is written.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/btrfs/ioctl.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/btrfs/ioctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ebb59d06b0c..67e8c5f457a3 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -1504,7 +1504,6 @@ static noinline int copy_to_sk(struct btrfs_path *path,
 			 * handle -EOVERFLOW
 			 */
 
-			*buf_size = sizeof(sh) + item_len;
 			item_len = 0;
 			ret = -EOVERFLOW;
 		}
@@ -1545,9 +1544,11 @@ static noinline int copy_to_sk(struct btrfs_path *path,
 		}
 		(*num_found)++;
 
-		/* -EOVERFLOW from above. */
-		if (ret)
+		/* -EOVERFLOW from above, report the needed buffer size. */
+		if (ret) {
+			*buf_size = sizeof(sh) + btrfs_item_size(leaf, i);
 			return ret;
+		}
 
 		if (*num_found >= sk->nr_items)
 			return 1;

---
base-commit: 7bf28227ce75263222261ca29d51e7289f313321
change-id: 20261203-kbug-l1232-af4d758bbf67

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


