Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653511;
	b=w7UvAm6Xjb6k28Gsbi4LCm5kfOOPaKNeQUeqVr7sTfZsXcTmZ4bPgX6szRD0lh45eO8i
	 RxyTeqrGzT8KDSqplaCyq7bNS4sbUKK834phZlW6y0eAg5lOPzucX/3ir5kBAUu86u2OH
	 tf5DZjsRlZ/8WiVAep7K+WbmCuCz1mL7TRI0itsaNLt4S4X5rqB4pfuUdIIQP58zR3P/+
	 dsYKqfODsGN7C7dm6i8Ldozva4+Ulcp6BuNYfuKpgHdHFHBIF/EPiyQcW5ml5tdfG2YRe
	 cNwDrOZTYgaolhN5sTK0ckhVsrzJsLV9OkVYg//MvET+MJ8+ADiUL1JClGobqs2hqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653511;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rpdgd6SYPdhinrv7xBMa8TgjHszkXPd42EfkSnFGfx4=;
	b=wYwyNTIFqPAUE884/RzaXEezuSHWRFUY5r10KszwhNumdpmNavkK42QN/H5IHmtMTv1N
	 CExUXpqNb1XKq6W54SMEAOXBFlDzB5mVXpUWssRXEn6n7nalCKdRhWsx1G1S0NxuMYTxo
	 ct39ujcC6HyiA2WJt1li65TZu+3tj3FugH+hgJhHn1HCNcg9vGzvQ5uCyh2E9612Z6zLw
	 m7KOAEtEt6CTR4yVb7R27wNdCPvPDpxxbjqYbWx8GTeCc4RM4rZ6suI8VvJO7sq5pdVQ3
	 WeRwGVoioSCydgVr2L/aSFpXx8tAqgYb8TS0e/5L1RxE8KA+1jJLhlIHErOmgB3xgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA2wmWHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBB1606A326
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA2wmWHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E891F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653511;
	bh=Rpdgd6SYPdhinrv7xBMa8TgjHszkXPd42EfkSnFGfx4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=SA2wmWHPJQjsxTkvIwEGp5ToNwhuosog0/zKU5gP3WMsa+V+Bz1fpr3yW8eEY11a4
	 XI9vjcjXOb0gTZghVKR1GziTpqgEWghPQlCZxm1Ms/I5Ll11V0GzY24Cjjx4Xxh/6B
	 0MF9fHguZ7GSOqAmXJhwv3Ql01aHZXPEHX60t7nipXlhuVKrWUi3qEnjMYTPAiR0rZ
	 7mvCEkAMrHOzADPUSwfjshYdJOKIXSuPncPl/JwHryq2FLVsOf9iD40w5RRjDjkQOd
	 nlgSduUwbvZpNGVvlAGKAb6vNIp6bo7XHKxPTx+HiHLXbWr2Cux5+NW1AZE505hdya
	 3Xshp/w6/nOSg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/6] btrfs: check we log all the csums for an extent
Date: Mon,  7 Dec 2026 14:25:01 +0000
Message-ID: <cover.1796653354.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796650570.git.fdmanana@suse.com>
References: <cover.1796650570.git.fdmanana@suse.com>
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

From: Filipe Manana <fdmanana@suse.com>

Some refactoring and cleanups plus add checks to verify if we logged all
the csums for an extent, triggering a warning if we did not and fallback
to a transaction commit in that case.

This is actually the same in the following patch:

https://lore.kernel.org/linux-btrfs/3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com/

But split it into several small patches to make it easier to review and
also because there were actually separate changes bundled together.

V2: Removed now unused parameter log_root from log_extent_csums().

Filipe Manana (6):
  btrfs: factor out code to log csums from csum root into a helper
  btrfs: remove redundant log_root parameter from log_csums()
  btrfs: factor out code to log csums from ordered extent into a helper
  btrfs: simplify ordered extent iteration when logging csums
  btrfs: warn when we don't find all the csums we need to log in the csum root
  btrfs: warn when we don't find all the csums we need to log in an ordered extent

 fs/btrfs/tree-log.c | 208 ++++++++++++++++++++++----------------------
 1 file changed, 105 insertions(+), 103 deletions(-)

-- 
2.53.0

