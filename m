Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780106;
	b=k20SqZCqSo99dqUWSS9uV8zl2RMD8DVqMMY59Pkx0dpTN6Ao3oP6BjvFdeG+tIx5OJSt
	 XT10pD5t2ajAb+rTr4Zud8AnjvjNP+yRbNAoZ/AFYWn/dG/b9EbY3L3jACR1CAkC8Ku6j
	 myV6f4XQmUeIcS9rULCV1zdVpX4mr2PqYTTfQKwhXDgUKeD64xdMgNpGkclBJ51ve01xM
	 DaJ9FkKOUyC88BIIc0pSkaGnqMh/IRYEY642nGnQvv7O8TQ7463YXjK4u/vRGaWJ5nWpm
	 w5YOcnX3yLTU1CIWZn8dtcEQwu4zY8/hEqeZpSvHWvlccJJOge1e877DXPTOq4e9ONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780106;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PNHCvSXM14Pt6QZexoAiCtkgwBUjgXIlhqnLiWPqrbY=;
	b=WBACbM2oaQSiBvbURtcJQIrZxLIIHwO4StqNrNXu4nmBWsLUSL32Nwpz2djb5HYko7eC
	 rGe/uXScpzWYQCigWrgiIZJ/g8I8urJvlPqoadPtPH1/Lc7PeVFrruob1lljMS009Qb4K
	 SfAPgAv4MhJiAB4ToRiOgjd9jiVOqnBrvha4J96EXU8+mqhOUd0/te2+b/HhOBzGn1mXd
	 Y47uJCc4NU0j2GdfS5Xpcvvu472hWIwkgeUqf7i5IEqSXjj5nirgxaBdJgRrL+igqUe4U
	 y4Fn2cTTIAxy3hsGoOYpWqTUvRpVLrpJdV27gyUXeMcuqdHc8FDqZgnJZ936VOZJoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0847D606A6A1
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 15:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0847D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c734afb8deso4924224b6e.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 07:21:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780103; x=1798384903;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PNHCvSXM14Pt6QZexoAiCtkgwBUjgXIlhqnLiWPqrbY=;
        b=NXOVcOoAYzXovZQdrHp2x9C+4k34CG5amTbLFN8UWiVjzCsDSVdyHQzpL7psgRr7Bl
         nf7OYc/YdyYZrMOkV/uNZVU5k0rai5qGKXaKps+uMbQcWKAVtoe2QTksPgTBhV5XFgyO
         QTdiABxFtQnPmA15qrjdr4vwcS9M7c6aUWbcAhg9eDtqI6rtVLsot4hliuzFveRtyDaL
         dFbOTR+woiqdT8HlcYbHP5/PwS+bQiAVWc2WXWs1PE7ofaaeL+dszc3cY7sib9aR1UG1
         YDLk8JTgEtWCVswkbRb39jTJtf0gZnwXEcJRObHKbwDo+pMTd7QSfOAVMmEDso7QZf5S
         jihw==
X-Gm-Message-State: AB4q+uE+rm4h5mtVpFfKrqJ4rQy1QFo6JlBfTXNvZYxT0K6jJ5YDe63G
	JqXYkR2UeKxcoxP3N5MNRNThLf2VbCiFYNnr8e/+R6bIToNou9R+XaB8SvBzHToXGCe2rKGKoqf
	eN9QKXPDuE0tiNa+rgZH5xUFiNml6GnTFNFRo44bi5C7qlbV3kdni47gnrlk=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6415:b0:4e5:c2b4:33a3 with SMTP id
 5614622812f47-585426e0d67mr3704848b6e.45.1797780103796; Sun, 20 Dec 2026
 07:21:43 -0800 (PST)
Date: Sun, 20 Dec 2026 07:21:43 -0800
In-Reply-To: <20261220152139.129510-1-ngocthang2710.1999@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b27f287.649a30c8.2d8e6e.0168.GAE@google.com>
Subject: Re: [syzbot] [btrfs?] WARNING in __add_block_group_free_space
From: syzbot <syzbot+6931616d57696102d8aa@syzkaller.appspotmail.com>
To: ngocthang2710.1999@gmail.com
Cc: linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ngocthang2710.1999@gmail.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> The -ENOSPC comes from find_free_extent() skipping block groups of the
> old profile while a SINGLE -> RAID0 conversion is stuck on a full
> device, although they still have free space. Testing a last-resort
> fallback to block groups of the same type with at least the same
> redundancy.
>
> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
> index 9b0a5c6b96f3c..834b7a4977172 100644
> --- a/fs/btrfs/extent-tree.c
> +++ b/fs/btrfs/extent-tree.c
> @@ -3766,6 +3766,30 @@ enum btrfs_loop_type {
>  	LOOP_NO_EMPTY_SIZE,
>  };
>  
> +/*
> + * Allocations normally only use block groups of the wanted profile. Once that
> + * profile is out of space and no new chunk could be allocated for it (e.g. a
> + * profile conversion stopped on a full device), fall back to block groups of
> + * the same type that are at least as redundant. Otherwise we fail with -ENOSPC
> + * while the space_info still reports free space, and abort the transaction.
> + */
> +static bool can_use_other_profile(const struct btrfs_block_group *bg,
> +				  const struct find_free_extent_ctl *ffe_ctl)
> +{
> +	const u64 type = ffe_ctl->flags & BTRFS_BLOCK_GROUP_TYPE_MASK;
> +	const struct btrfs_raid_attr *want, *have;
> +
> +	if (ffe_ctl->loop <= LOOP_ALLOC_CHUNK)
> +		return false;
> +	if ((bg->flags & type) != type)
> +		return false;
> +
> +	want = &btrfs_raid_array[btrfs_bg_flags_to_raid_index(ffe_ctl->flags)];
> +	have = &btrfs_raid_array[btrfs_bg_flags_to_raid_index(bg->flags)];
> +	return have->ncopies >= want->ncopies &&
> +	       have->tolerated_failures >= want->tolerated_failures;
> +}
> +
>  static inline void
>  btrfs_lock_block_group(struct btrfs_block_group *cache, bool delalloc)
>  {
> @@ -4682,29 +4706,12 @@ static noinline int find_free_extent(struct btrfs_root *root,
>  		ffe_ctl->search_start = block_group->start;
>  
>  		/*
> -		 * this can happen if we end up cycling through all the
> -		 * raid types, but we want to make sure we only allocate
> -		 * for the proper type.
> +		 * This can happen if we end up cycling through all the raid
> +		 * types, but we want to make sure we only allocate for the
> +		 * proper type and with enough redundancy.
>  		 */
> -		if (!block_group_bits(block_group, ffe_ctl->flags)) {
> -			u64 extra = BTRFS_BLOCK_GROUP_DUP |
> -				BTRFS_BLOCK_GROUP_RAID1_MASK |
> -				BTRFS_BLOCK_GROUP_RAID56_MASK |
> -				BTRFS_BLOCK_GROUP_RAID10;
> -
> -			/*
> -			 * if they asked for extra copies and this block group
> -			 * doesn't provide them, bail.  This does allow us to
> -			 * fill raid0 from raid1.
> -			 */
> -			if ((ffe_ctl->flags & extra) && !(block_group->flags & extra))
> -				goto loop;
> -
> -			/*
> -			 * This block group has different flags than we want.
> -			 * It's possible that we have MIXED_GROUP flag but no
> -			 * block group is mixed.  Just skip such block group.
> -			 */
> +		if (!block_group_bits(block_group, ffe_ctl->flags) &&
> +		    !can_use_other_profile(block_group, ffe_ctl)) {
>  			btrfs_release_block_group(block_group, ffe_ctl->delalloc);
>  			continue;
>  		}
