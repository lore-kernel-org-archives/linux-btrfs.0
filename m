Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798753766;
	b=jLiTXkjgbEbSslC/aJVUyDT5tljLXhlKfurf2BmyYPGJOh2Pb3akKtN4dHM0SHgM85Bo
	 Y0E8WXiWIhEP8sm9BDYoVbwvbHKUHIksJKrxipezdH6CzRv9g5FRY7Wj2umapg7DrW7gq
	 8Vd37VldjWxjMNmzIckbyY/KoMzo4kX//aHCa8DxGYTeW1EHtImh6zeUf4JNz0k90oZSy
	 AI+8hZH7+S49IHjrzIsZ4shpVGZuJY5TytubyF/tOfIukm2AIjRkbIHk+zEX+6oEnmZHu
	 hlccHm1YQB3bQ6+yIsZLNJngNN8MOEs0d5IsCi8Oz/ZACeTABLkN7VjgmQGRwPizSJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753766;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xGTOmPjRjXxDnW/aLZ5vyR5erzJuzQKgg/LNLd/CETE=;
	b=LCJ77wh4UNQK4bUTRgihNVMhTQ1XXhN6KWivyaYsLujg8snpXRU2RF12OfB4KAY2bM52
	 OeJSxOMyAQBCgqxmKXx5r8qNz4WeuHMB7OJ7rtYJNFMOkh5fPhHTja1/mmSk4nkYcuccN
	 VotNQzUWbsx2YuVjGfWeDYKJnLd6sz9bBdq8LKdBr1vkosYCClCC/QGu3pmDHhTzrRtSF
	 9Rry2zTaSxANne50j/2HoWqP0q5OILD3CiPJYFIT8DxbPvU8ap6NPFVyLcOxeIeFzhfkB
	 LpjHS3a5yOGOAQjsmSyrv0ZjLwDari3rYx2MTL+sDhavEYJlKt0wpGEM+yJF6uU+9nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeDDyD3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1E6606A31F;
	Thu, 31 Dec 2026 21:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeDDyD3k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798753766;
	b=gvjzvYS6iMLpLS/RSrY0ufzq3eEn+JC+ArbdtbcL5nordbm7XKp2xVU7e9FJ98uCt2ve
	 zepM7csmDJPuW1f97ORC8/zg1pBZ6vjCAcuxdfZdijkn56Zwtt2STRR723/HbBzfklUCm
	 8U5Wyjkj0hSdVLJipRzP1+jF4oX7VZNjBUnxfN/ijm0kbpfhKxdryOAcyoqksazeQg86d
	 V6kMwlIkyG8Sbq5o9wZJPY+oYbXh6GvHqV+RAS5Bvpj4SbMLOCP3eCskHcryJ8FgQw4AV
	 /gFsJyjJxHIU9Zj+cqB6jzroYK5mksdZl5IMGpcVUdCKMw40xoRCqW3Ojkcxm5sGklw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798753766;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xGTOmPjRjXxDnW/aLZ5vyR5erzJuzQKgg/LNLd/CETE=;
	b=xQ06KhFHcVb9aV8wzaIzc4J7gvkrhm6RK2Vd7SZFTyV5BFa0itfwkgXyQng26Jfqeec1
	 71AdX7ctkGnDXlRxZwtNYTkUKkN8HeetU3qKooq1qwQTiwkgRkU0ZQaA1zvHrb6oV4enD
	 wQJDEk1xJNd8rxe9NbB8ZnLM1GxAT+SMsaszZ1xtJdNsX4FNmkAoeCBBXjwIRz6KBN9XL
	 FqhfjsY34IJpT+upiJ4ZnzUQZJqSFNlDg+0Lg/Kswt6rYdl6TGoOIt0uWzz4PkWRNQbTF
	 WgFrZx7fZANQZRueeQ7SvSPm8S4QEkFll5m5RxqqTYpD0MeDFeCtozD4IoDTAEdeVYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBF4C1F000C4;
	Thu, 31 Dec 2026 21:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798753766;
	bh=xGTOmPjRjXxDnW/aLZ5vyR5erzJuzQKgg/LNLd/CETE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oeDDyD3kEq1mz0MkkBAaxLLkbOG5oauyC8BvJYlrep7eVmuHLdjdi/MUQDS/jkMI0
	 P1xTiHwE0Axsff7FlNn43NRjrCr+tPJtw26D+AQLaqs0A+ylfB6TwrivqqNYpYh8Yn
	 SfkYosvTRZPJUR+lSXzTXv8UoJRYrmMUIbZsZt4vXWs9QLWWCTgpuATxRMOvPPAL6r
	 Czsz+xwUSYd7VX1AYkoGFsWLh3zm+1kk1WlF6pyjlJGlReLHRA22l3Uk24wLPER/v9
	 lU9fniVtq6dCmpjcYEYZv0j8lnBX0Wyi8rESwZ5xNr6VB8oQEQKVstK89iRljzmAA3
	 4aiaDyIvGhfgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D37154EF6;
	Thu, 31 Dec 2026 21:49:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v9 0/5] btrfs: fix truncates that fail at the qgroup limit
Date: Thu, 31 Dec 2026 22:49:23 +0100
Message-Id: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwWrEIBQF0F8ZXNeijsY4q/5H6cJnXiYWGlM1Y
 cqQf6/OUAiBQDfClfsO904SRo+JXE53EnHxyYexBPNyIm6w4xWp70omgomGC6Yp5NgnmuM8Opu
 Rfl9jmCfanjnH8shOOlJup4i9vz3c949nTjN8ossVqw2wCSlEO7qhfj3ZPkQ64i3XwuBTDvHns
 WyRFfob0R6MWCRlFE1nuAXUAtq3KYYcxtcvJHXEojYKV0eKKophwqIS4KwRe6XZKIIfKU1RJJh
 OSsF5D7hX9L8UXRSFXCoD0JfuXmm3ijhS2qJYbZk2zVkzDltlXddf9PIctAUCAAA=
X-Change-ID: 20261207-btrfs-truncate-qgroup-8311e8314d4c
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2391;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=1LckO+c/e9aj5Ovit7NVtCM/+V9LUVkYHXIDSoMNGDA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyzs483L3k6/03eJdNViecuHla+a+/Wdzz62Z/fDVnTW
 wXqs4Mmd5SyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAinjsYGWYHHljwolBWteqF
 9bs9HmxLvu86+Uzw1qy+a4ESpV5bvNYxMtwSYbm+YuPSWzPb5We/tzuQFmKqlOQ1IyggxjzDv5D
 pAjMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

A shrinking truncate that fails with -EDQUOT can leave file extent items
past the new size. A later write past EOF then over-counts nbytes, and
"btrfs check" reports "nbytes wrong". btrfs/232 failed 11 of 360 runs
because of it.

Patches 1 to 3 let a truncate work at the qgroup limit. Patch 5 handles
a truncate that fails for another reason. The extents left past EOF
are dropped before the file grows or is logged, or when it is closed.
Patch 4 fixes a lock that patch 5 depends on.

In the fstests series, btrfs/368 tests patch 3 and btrfs/369 tests
patch 1. The other reproducers are in linux-ntfs [1],
tests/btrfs_truncate.sh.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v9:
- Patch 1: rewritten. The truncate no longer fails when the inline
  extent can't be written again, so there is no size to give back. This
  replaces patch 6 of v8 too.
- Patch 2: Cc stable, no code changes.
- Patch 3: one transaction start less, because of patch 1.
- New patch 4: a direct write could expand the file with the inode lock
  only shared.
- New patch 5, in place of patches 4 and 5 of v8: a failed truncate
  keeps the new size and is finished later. Nothing has to look
  for extents past EOF any more.
- Link to v8: https://patch.msgid.link/20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me

---
Ernest Borowski (5):
      btrfs: do not fail a truncate that can't rewrite an inline extent
      btrfs: do not fail setattr at the qgroup limit after a size change
      btrfs: do not enforce qgroup limits on truncate transactions
      btrfs: lock the inode exclusively before a direct write expands it
      btrfs: finish a failed truncate before its extents are used again

 fs/btrfs/btrfs_inode.h |   7 ++
 fs/btrfs/direct-io.c   |  12 +--
 fs/btrfs/file-item.c   |  59 +++++++++++----
 fs/btrfs/file-item.h   |   1 +
 fs/btrfs/file.c        |  50 ++++++++++++-
 fs/btrfs/inode.c       | 198 +++++++++++++++++++++++++++++++++++--------------
 fs/btrfs/reflink.c     |  17 ++++-
 fs/btrfs/send.c        |   6 ++
 fs/btrfs/tree-log.c    |   8 +-
 fs/btrfs/verity.c      |   5 ++
 10 files changed, 278 insertions(+), 85 deletions(-)
---
base-commit: 1dde469a00192a3331d783f5101a427a7add71b2
change-id: 20261207-btrfs-truncate-qgroup-8311e8314d4c

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


