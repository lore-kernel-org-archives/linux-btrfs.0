Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464776;
	b=EBxjYy3xg0uSzHo4LaIA6cb76d6RMahYtyd/Yi4Lh2eHyAk93aLGL82FSMQwuMbzCIbJ
	 8htrF5hm71PR7oD6sTZ6u+/3S9v7QJXh5PCwFpuCP3vRgcm35UnpTWHA/2mdaf3d9m6R7
	 p8VJWCTxqMUFWzNHcrknLfXvkAx4m+ptrIluCFcqWiTSocriuoTZ5qwsE3jPc9RVJoLaT
	 QECp0bvclLyyiHxdNcn+/CGTnzyCWOGg1KJ7evpDn4Q35I7UMadFHJ8DMODtEmIjvWfNh
	 aiJYSRquo9iTZzlz9dgJwkLlGToU4FOTZWVkWhPbwlOs/TYMsmB3M4Xxrq8hZoo5Pbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464776;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=M7eUsnb3UnJQnJyfF/gaZHOdjtW9mge9CjOu8AbPVec=;
	b=2bTWqi51t0SwHiyG3Eg6wv1xLFv5TswjGgMCyqcMnbftS86vMxkz49k89Dmcp3Gu9DCF
	 pcAH7r4tgspLC5r0iDpL64q5pNyIEWhBEq53tbSl20HiSesvsJFmDyhx0P60rc0fwJ6so
	 vEvCyWTIscuAsICxTooFAlUQvSEJXox/KynUzJYE0cRJFAoCmBgdoMbdMcM9sEKOyL8bW
	 b1a7ky3m+vOlukonMvgxixMxsnbtOCmMcTCQsuE7i/knY3x3w6Kv2Tns3g4WeWsj850aV
	 nFhRxJKdfuEEJcg+cO4MnqUT/uF5D0PGMFrq1iGM9ww2WSTHpPCXf0aZAu6T71LEG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rjhKBOe1;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA939606A322
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 09:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA939606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rjhKBOe1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796464772; x=1796723972;
	bh=M7eUsnb3UnJQnJyfF/gaZHOdjtW9mge9CjOu8AbPVec=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rjhKBOe1xvsjoZRp3Nm9oChnkEmqkuLGL5kMbk9H0sqpck52dKd9rdii8WrIYi5nx
	 Rh88jJM9eafYoiBTiabM67fSakPYDE6YVV38J+9srIZyz8EOAjpqoLTO82Vzxmhh95
	 ucZXKF/UberISiJfnbZqeBRMxiyuOR7QQWrCmsYIXB4jsaFA+Na0+fItDiPUzsmLq5
	 /HqcdfQI26+Qi932blauBOviXoJJXky569fn7qReQ/MXC8flJ02j4fDAHOhpsBaj03
	 vkonsu1SCavIv6pq3wejHvBhSlvk9KgnJnzD3THxmywHsZSCzLisYzkpELwagI6SaV
	 JGTLtfdJV0nEA==
Date: Sat, 05 Dec 2026 09:59:27 +0000
To: Qu Wenruo <wqu@suse.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: ernest.borowski.git@proton.me, linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH] btrfs: do not split COW direct writes at old extent boundaries
Message-ID: <179646476428.2779606.1645305774261776992.b4-reply@b4>
In-Reply-To: <1370041a-6373-4b1b-ad51-f019671add11@suse.com>
References: <20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me> <1370041a-6373-4b1b-ad51-f019671add11@suse.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 692e7eae0d2ed315bff43f45c115f56f127496be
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
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 05, 2026 at 07:39:58AM +1030, Qu Wenruo wrote:
>> Fixes: e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of fallin=
g back to buffered IO")
>
> Why you think this is the cause?
>
> I didn't see that commit changed any behavior related to this.

You are right, that tag is wrong.  e9b7b9d9e78e changes nothing in how a
write is mapped.  It only sends direct writes to checksummed files down
the direct path again, and that is where we noticed the split.

The split comes from commit f85781fb505e ("btrfs: switch to iomap for
direct IO").  Before it, btrfs_get_blocks_direct_write() reset len to
bh_result->b_size before btrfs_new_extent_direct(), so a COW write
allocated the whole request.  The conversion dropped that reset and
added the min() against the old extent map before the write path in
btrfs_dio_iomap_begin(), so since 5.10 a COW write over existing data
stops at the end of the old extent.

v2 points the tag at f85781fb505e and rewrites the commit message, with
no code change:
https://lore.kernel.org/linux-btrfs/20261205-btrfs-cow-dio-extent-split-v2-=
1-03c41b39af5b@proton.me/

