Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928040;
	b=TTVRUvw26x2TexrqxCWJU9GGbwT7BimzDulbYtu+kLx/bSItLdhHB/iGM71JcRBG0q6M
	 XhGWCeRlFH4EWEh7OZfry3klJ81X2uhGXdCk6SjW9JfrfTKBG6lXKxjlByDpFzSEoqEhG
	 993JydBRX0ovVX5nh6AKPfYKRBXAIBgw+Ln04/u5Gp4rUEJRGbZopf/kbFCsuU5AA2tnt
	 w76zCPKTRhATIxUyUJLUKHGlEno6RjfNFLnVJNiQrIwJp8iP6l5fdQZZZK2Vc7xH3mVN8
	 d5kpw8gQGoPyP3PWUVJOTvvL4IRNcy1ghvpIVLAQh0nIwL68d5JxWP46hcWCeayjltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FesBYWtvh+/S8l/ah4Chw/hL61tL3hjGva61LmOXstE=;
	b=SYOHwFwaioCrOssmlxNocuAhYujaNHW1aCXYGNJLCdPJqh8Fa1OXIuq8TXYar4/sAEaq
	 JnaIHQ6zqyWdgURUk0ENVNOf2eVY3PsREfz2suhp9y66ykpAmBRhByPcyjrNCQLdLF0yT
	 q42LBviA2XJL2awPlcimgj/7EDedWhMRUuksditdJ4zyDHmOMQ1dFZU0Nl3lu4aqPiLrR
	 NXDL8lwcEbSUEfwC8xqktHNwdKpbgKxF6gxtdmdEFo9RSpWIVZKqkk0fxh6XxDzY4OJbV
	 WmaqMZ7pBuLZPOwTmak2KlGPQfAp60bPkdsxcXLo2W9jI5kiWinCBWk315f4GcQTLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDztVM0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A01606A325;
	Thu, 10 Dec 2026 18:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDztVM0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6444C1F00A04;
	Thu, 10 Dec 2026 18:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928040;
	bh=FesBYWtvh+/S8l/ah4Chw/hL61tL3hjGva61LmOXstE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FDztVM0RitotPtUVECloLl88vR2CifK13FMdWqJ4onwxzfMQLe423N5ulrnKu+/vP
	 3zrLrphfPD2cc/haIT0A+dgDJdT+I5sxpyTA5a/uBpOqYgLroqCPyQqAHQD1NgevQL
	 IGiQyi8/d8+7Ge/IMhlNO/EPPf2O7axXtr+m7tAdLr/jvwniCUIVw7jmDlEs7Zm0/6
	 xbnMJy3qHIAgXjFVAsyI6HE8kSbUmdWjR1P5IWb77z7EEv70ij7g/1kr3xxIlsSiip
	 X7ne65YRDwUp30F3XlU9WGLmOw+wyyEbUDJHLM907+lmWlrtTZ0Xl2OxD2Zzw9taoO
	 DmucSApavurLA==
From: Sasha Levin <sashal@kernel.org>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"dsterba@suse.com" <dsterba@suse.com>,
	"willy@infradead.org" <willy@infradead.org>,
	"boris@bur.io" <boris@bur.io>,
	Salvatore Bonaccorso <carnil@debian.org>,
	"1156911@bugs.debian.org" <1156911@bugs.debian.org>,
	"Heise, Dietrich" <Dietrich.Heise@rnd.de>
Subject: Re: [PATCH 6.1.y] btrfs: fix NULL pointer dereference in btrfs_read_merkle_tree_page()
Date: Thu, 10 Dec 2026 13:40:26 -0500
Message-ID: <2026-12-10-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <BR0PR01MB058296459583C84ACBAF5A25F6FD542@BR0PR01MB058296.eurprd01.prod.exchangelabs.com>
References: <BR0PR01MB058296459583C84ACBAF5A25F6FD542@BR0PR01MB058296.eurprd01.prod.exchangelabs.com>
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

> Check for NULL instead, matching the 6.1.y semantics of
> __filemap_get_folio().
>
> This fix applies only to 6.1.y; mainline is not affected.

Queued for 6.1, thanks. I set the author to "Dietrich Heise" so it
matches your Signed-off-by.

-- 
Thanks,
Sasha
