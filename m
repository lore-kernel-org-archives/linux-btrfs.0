Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360957;
	b=eXMrEEezrBRdmnfAzBOyWJF14zwTsvD2iZ/+0E7XaXNb+NfbEWaxv63Fy/T5tKIiLOpE
	 BgrB85xgZg/ZYM9w2i60k2gMMWhWYY39TSpCkAzVJ3EhxD+ZcCugIorVlwsSSZ/xOfmpf
	 WvsYYECH9INoj18XkARvSyF6buY8ZxOWAv5nuLCbAV9FsYEaCMOSxlM8+mtca14dp3Jma
	 MInlMGQgy6y/EI4d8N8th5A3VL9WkXCkDcM8REGibZb7e5M4W1qgJfT3K/+Gs4Pqgl0Dc
	 WCGp2xvbG5MKzBva3SM300Y1NtTKcYcC/tj0Cybwr3d3+yrC/fYy7razdrhgHJ9XlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=ilOoxxphUxvEkKqr1kVg/AauMIREK3Q+uB/0U2xlujw=;
	b=3w2zh29P300oudbnN+fROUG4+CUOecGJn8cxzlLSdw97Wnnt9QUYj6HrultUqfoV+eZn
	 vrx3yDST0rF0AjEGB47e74cK9/uGwt2JucNJDWMj+6m7so6qoAgmLm3ZoKoz9fHbM6wAP
	 6fDYtLZyKx8xahlbGdgNV9ateE9I2pBW3ou4pTq09LCVR5iB1eTJHrdTvOnWWUICqlnA6
	 v4ucm37ydMXBIObI2WdBa1WDRcTjwc+cveyhP8hzqLBFJPP90YIiPOnJCYjS/nJaMPeG0
	 GOzOenxqmU6Fpmp2Vr2AKmhoi/gtcjWUOUhUTTSOFVYqDooWitK1u1U5bRPk9LY+3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SPQ/1Ldy";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B406606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPQ/1Ldy
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1661354a12.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798360956; x=1798965756; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilOoxxphUxvEkKqr1kVg/AauMIREK3Q+uB/0U2xlujw=;
        b=SPQ/1LdypVECSCiE4cBANpcexAMLJCbSF8l1/x4SNLS0dGP6fdU748SKrHjGuDnV1p
         DqmLO56c6ZvoG9vlkxzPc0WeZkjU517wiXd5i+Fdp5b1BtX4R4JEeFcmEVtX/brzQZzG
         lPe8zAwoWXFwUQruNSOLPE3ln/uYySB+eXR3l9KBiWWtb4O4fsdzuQtdh8q/t1AErbxp
         Hh7Ui9Hnl5y9jJaVyO3WDhGfAzK7jbuKAIsIhP0T/6oDvXdmg8YRDE1WjcZinRp2YGyw
         a3llno2ljYQeBHwb+N9zYQBJBS9q3jcgjOHIKYOZ8lKvOkVKTYCK+7x9dSEDTHHIYkjG
         bjTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360956; x=1798965756;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ilOoxxphUxvEkKqr1kVg/AauMIREK3Q+uB/0U2xlujw=;
        b=t/HdnbmjrcBCeYos3AnZYLzARkqbGq98ObF3ZWFy22fSy5cG59u1Bp99Zh+pVXqiHQ
         ENlteTTl/ABnIFUBXofn0k2pdsa2Ldk2UU//5R4sub/ikVFX/opOMbMuE9WxmyVm8R65
         knh13cXES4LSSSH/jD0U4IscSssIGbzf0raxNmR927hapiJYfoHKw5e3yTLBFuAWyQnU
         m8B6dpF+q92UX1E+d2AeREhczHXxncis37LV0AeW1+kSNBmYCteYM5/a2NSAVzx89nYl
         2XgyZeyFOZF0mc+BIoSL/5IQ78TtoqOsZsy+WKCHpK1TTwhD9ER1gZGjDl+9Fs1E7PAO
         0xkA==
X-Forwarded-Encrypted: i=1; AL+hErHioLXAoL64klpSVmKE6MQPz9BGguycbSISmj369u4YHlyHNn+uNtoWCdrxSfwqlF142bV6SqQRT1qE8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkHt7ynBU4CdaFgPoWWua26uOo78KypSSIFruYu9GaNdBA5m2E
	/VWjbJK1wVJXa4tlwkJDyDdEHzbImuy2C6QDxbv0oWRp2ACPEWVcyKLq
X-Gm-Gg: AZFdTZcWvnjvhHiCA76woUZpAyu3L3okQmIc6gs2x6MiL8UosLW7hY/jGmCdyUWVvnR
	f2xF+86M+/jWmibocynClXUR1okWYiAI2kTcfFPcAMaxxqM9ahvn7YGmYVG0zIvpSXJ9B3bxTtX
	UaqoKcxmganLdMKrU6l0FM7oQ/2jYrq+3m8IVl/poscnR46XysKydE8gHcJKaEc7Jv9BHhvgv7k
	GzOpo1P3J7DC0o7lobXHGKCFQda/DHi0ZrnRm0BKdzcslKh672W5HPNxOG4qOUvBfU8CBwVooyk
	RBQfQ3QNksxo4zg8IsLhQ7uEbVEXH07gHK0Z/EJslDomABoesMP5Rurqk322aZs2GgcXfNEWini
	lXlMawwiZOX5GiDLEJM5XqPw19N1AJoDBt1iNZrV8Mj7HAT2n/8vKXEsC/YMmjjxOvnWivKI3Hq
	ZBOLZ9nGWr9470w5B54LtdZftYTwgP6+rtcaQrJ00V9p2wVF7O1cmQQNjUkvjNPc2PIO9+X/iI0
	mhGREE8drE4Znwe6YTAKhqPD5/A9tARoMHAsKuErk2LiEDJr4L0u6YxEYwtgQmi2spoOQAgfpA9
	zue2COoHv4jis0/JNl4xbJrQ4njHd2U2HDTnW0lJGKmbacTH7ysiRAA4jOSs6WTd7auOl4J196A
	dXgU=
X-Received: by 2002:a05:6a00:23ca:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8f274daf83dmr14341790b3a.11.1798360955604;
        Sun, 27 Dec 2026 00:42:35 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8f24626bad5sm17955913b3a.33.2026.12.27.00.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:42:35 -0800 (PST)
Date: Sun, 27 Dec 2026 13:42:29 +0500
Message-ID: <2f58ddd48e8639da419b8d7807905d0f@gmail.com>
From: Umer Saleem <umer.saleem.lke@gmail.com>
Subject: Re: [PATCH] btrfs: fix qgroup reserved space underflow race
To: Qu Wenruo <quwenruo.btrfs@gmx.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Yifan Deng <cucdylandeng@gmail.com>
In-Reply-To: <08eb7dc2-8ab8-4451-8c4a-3903862488c6@gmx.com>
References: <20261225103929.364881-1-umer.saleem.lke@gmail.com>
	<08eb7dc2-8ab8-4451-8c4a-3903862488c6@gmx.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Qu,

Thanks for pointing me to the Sashiko review. Both points are valid.
The per-inode mutex fixes the reported accounting race, but it
serializes parallel DIO/mmap/writeback and blocks the NOWAIT paths.

I looked at whether the NOWAIT blocking can be fixed without touching
the lock scheme. A trylock in qgroup_reserve_data() is not enough by
itself: the buffered NOWAIT path allocates the changeset with
GFP_KERNEL before the lock when it does not have one (qgroup.c:4325),
and btrfs_set_record_extent_bits() does a GFP_NOFS extent-state
allocation while holding it. The -EDQUOT retry also calls
try_flush_qgroup() (qgroup.c:4374-4388). For the NOCOW direct I/O
path, data_space_reserved is false for IOMAP_NOWAIT, so skipping
btrfs_qgroup_free_data() when it is false avoids the lock on the
normal path, but btrfs_split_ordered_extent() also reaches
alloc_ordered_extent() from direct-io.c:771 (ordered-data.c:1256) for
NOCOW partial bios and would need the same skip. The partial buffered
write teardown still goes through release_space()/shrink_reserved_space()
into btrfs_free_reserved_data_space() and qgroup_free_reserved_data()
with the mutex; the cleanup callers are void and discard the qgroup
return, so returning -EAGAIN would leave the reservation behind.

Batching the range_changed loop does not help either: a single clear
call still does a GFP_NOFS extent-state allocation and can reschedule
(extent-io-tree.c:685,869-872).

I also looked at removing the mutex and doing the bit and rsv update
together under the extent tree lock. The tree->lock -> qgroup_lock
order already exists through btrfs_clear_delalloc_extent() and the
meta reservation path, and qgroup_reserve()/btrfs_qgroup_free_refroot()
take qgroup_lock and walk the qgroup ancestors without allocating. But
the reserve side has a problem: if the hook reserves per state,
set_extent_bit() can drop tree->lock at search_again()
(extent-io-tree.c:1390-1396) between states. If qgroup_reserve() then
returns -EDQUOT halfway through a range and another writer clears
those bits and reserves the range again, rolling back the states
already set could then clear the new writer's reservation. Also EXTENT_CLEAR_ALL_BITS includes EXTENT_QGROUP_RESERVED
(extent-io-tree.c:669-670), and evict_inode_truncate_pages() clears
all bits with a NULL changeset (inode.c:5575), so a qgroup-only state
can lose the bit without updating the counter unless that path is
covered too.

Do you think the per-inode mutex is still the way to go with the
NOWAIT paths fixed separately, or would you prefer the larger
extent-io-tree change to make the bit and rsv updates atomic under
tree->lock?

Thanks,
Umer
