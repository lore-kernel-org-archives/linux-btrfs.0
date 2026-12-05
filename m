Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444533;
	b=neCnxGlmytZKGP4s2dglEEvb/ENiN+TMkjo1xY6UDs0yUl2byD67X9JQkJ10WhKMawcZ
	 PotD45dXH1+dLXB7jYRvfzR9KMRC+Te48hXfPPJRnOYIn4aF8e4Ea7aNiFhVdGipJ7B+W
	 GQO2qkrDsagnc3UG5cL18IAQUeHnTM1iIayEWRW75rICw8eiI7saLNx7UlHzCyXveTMkN
	 9zT3DnNotWXY04UqecDo0R5+oSOS1rzCQ2Dh5LfJwMW4GxXXA9ni73NfGhbV30GbuL4wn
	 zK8FdIVK0sYpEv/W2Z8h8RPb/5si8oXbq1tyu8cP215lhYGAoz1BLEdMOIqGuC/gyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444533;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bC3B8gWgZjey6Gi8o0g00jOx1xkjd+QgUC/hsZF3BWo=;
	b=Td751e1HPZH0Ae4Kh89YJXehCo4zwSmTjRzpUsWErNTqEvdCRj2yOTn5Rsjq6/de7bhr
	 I2S50WvmKiNvlAX9hJBZylOJXvk4IDMCk/bPQN8CtyFBil3jB3Dbiduvmlqo7nej8CHq4
	 JIOuJ8EvGaX3bODj3t3HY07LdTYHS6lSkVC8wLeMxyMXf0UzE2uz7Ha96Qo1dGfbAaWhf
	 ju7/Q8nm9eHZ9948JwiHDwM5HPwV4sNHliqsm+1h+gZherN919wl2RxE4TSWDkh3yeD2j
	 YeBmYjxI9UmTaJqZfk5H8ecdmPqGFgV+LNnU+2Nu9HSkgAcqXWxYMDqFPTxFQrY+PqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJKTQCTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F04606A322;
	Sat,  5 Dec 2026 04:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJKTQCTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6E4F1F0092B;
	Sat,  5 Dec 2026 04:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444532;
	bh=bC3B8gWgZjey6Gi8o0g00jOx1xkjd+QgUC/hsZF3BWo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=kJKTQCTfrDxfORlofzJ9tiHs0adYXH7iyhe9L5tGDUkBg8+Kqbj8oWYnYIb8m0zzS
	 znrl3HLuNI7o1qlYb/a2wkl0Qz298kLE+XiGUpdwseUfLd0WBrSY6i9O+Hkrszz5/A
	 3bvJABSyLsnwKZzAFbrjC3scJM81s7Gl4uupwXfNuZ7VgpDggJQJKRKLn7toFmmabo
	 XLpYVePj3I09Eouzd6D3EAPOtxOCPgyc/sjyZhJgQclJKuhnOMPiuzSnC/FsTzfwb6
	 F1KlZ2akc4FAv74cW9INVb7jT6gpIlS10N5tbxH9N91Bac/mvTAafXBwa2jSmtNgfP
	 hW2wXwpZIGjyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD53809A12;
	Sat,  5 Dec 2026 04:22:12 +0000 (UTC)
Subject: Re: [GIT PULL] Btrfs fixes for 7.5-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <cover.1796316282.git.dsterba@suse.com>
References: <cover.1796316282.git.dsterba@suse.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <cover.1796316282.git.dsterba@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.4-rc5-tag
X-PR-Tracked-Commit-Id: 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 28a23309c8e40d651faf4cc3cc9b71458a11b987
Message-Id: <179644453116.2062402.16666611146114253964.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 04:22:11 +0000
To: David Sterba <dsterba@suse.com>
Cc: torvalds@linux-foundation.org, David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat,  5 Dec 2026 01:13:01 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.4-rc5-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/28a23309c8e40d651faf4cc3cc9b71458a11b987

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
