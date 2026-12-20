Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799177;
	b=BbxBGlc00+Q/Fue9PCUJ3EGnBWLJrDlggxjddNk5Xiwuint8omUbFnMlpSnNJKpJ2QXh
	 MWB0PueuUPcxkOfjKfpzmllrvf390c3/YEu3AjhVNosHppZFWf1QC3zTtSIl77YvhitCg
	 rH1QKBsbs6r1knF9ZrnW5RXm+3p6xF3ZSxjDfbiZSuzgHU+Fk3Xd/WW/UsA1S8HFGnYe7
	 mdvygpLbUPYS5u/Sxd+chO70c93JiS9PFOSUJkOS/LqKsylJ2opTiZUwGlurgrSBU0WdA
	 koyCkm+G+lL/+OSePIfErCTXLarnCwrgCyyYXjRyzMAA9JXxly4n4FYlqSaHfIrxAAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799177;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=Knv74EfQEy5vLV9w0V7lp40o2u+nEYJW1PFhwM36H0g=;
	b=LCu7cp/xaJQLQH2QGntkip89pB5adFKNcfvuQwnF43KjTalc8l5zse27XIqbHm0YNx1N
	 ndetrHrHpO8JDPwS9kVNlAqkTdcxfoeu2Nvb+ETe3yrWcNxYYLcrfAoR70oS4thpR8RP6
	 QliadXQ7Ywuzsvbadsz24LbKZHUeo3lVin4cJ5rkekfomgXuj4hwl9aQziAutWbh6wpHb
	 YuzrJspUM9xOuiJGfb489tHvy5NkUGV/sLc96kz5T4itGtu6SBa5QlEPXf2Fc1B6TcRT+
	 dHeAdCLs2kd6fP155yKGeqP1WbbE7TOyBuhC3svE8z8GZIMpPadDml0GhGa60m4lNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ampx.net;
	spf=pass smtp.mailfrom=ampx.net;
	dkim=pass header.d=ampx.net header.i=@ampx.net header.a=rsa-sha256 header.s=fm3 header.b=XMGiF4j4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ow4spYhI;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530F5606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 20:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ampx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ampx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ampx.net header.i=@ampx.net header.a=rsa-sha256 header.s=fm3 header.b=XMGiF4j4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ow4spYhI
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 849F37A02B9
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 15:39:36 -0500 (EST)
Received: from phl-imap-03 ([10.202.2.93])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 15:39:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ampx.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797799175;
	 x=1797885575; bh=Knv74EfQEy5vLV9w0V7lp40o2u+nEYJW1PFhwM36H0g=; b=
	XMGiF4j4aSAKj1GT2wzplsoOp6X822ks2TzH8QHb+asf2VcuvmOrgL6dOSxjuqD6
	MCnoQPNpVrUZqBTWP5r4Uc98PA9792u46SJyzoKH+ObrkpeeIksBPTdUgrrgo/+T
	V30hwZtHxtfR2lupEWFnroz8hNyyACO9+fAsibHgS93eJcHvTk/+3WoOjMjCHmuh
	VJ8kVDUu3YURmZ2C1dg1fvcXfnbykNYEjsJJ3oR0BywC73rb1u627yoTRtFDxYI4
	gSKZXPSeUjnMg3lfdBIYrdagzOxTbI48T0VJ8G5quhPl5+okMMDfOEADuREpUbQE
	+hfKn5AlFxzEFiqnApB8aA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797799175; x=
	1797885575; bh=Knv74EfQEy5vLV9w0V7lp40o2u+nEYJW1PFhwM36H0g=; b=o
	w4spYhIdg8l++SeuL/NVjeeZYzxtxsxl+ur7g75YtP4TOwMfw7EmbO5ObQ4z2Zus
	AXETZdg97nIKc+iYMgjIsMBXQkomu64AhcFQKAd/s17LlMq9KzuqagIU0Uu4cz36
	uV5mMK/WIVBaYYew5dV4uAqKhAUTCp3sAhAgkZeRpHf88mtMee8mgXAVR27ON8lq
	p1//Y3uprwgVOsVwT5GaBz0I3vjm9+/LIHHnIUw6efDz7kplKlxFySmqWzVoVdX4
	obrImf7/HL3Wjjj78CKwBzOrywtNDH8tIG+mrvn74I/SiPAhO6wpaGr/A6l2D2Py
	wkk0l/b5LxjhO2bwxp7LQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ampx.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797799175; d=ampx.net;
	mf=PHN0ZXJsaW5nQGFtcHgubmV0Pg==;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:ZcK0JqPgvcqT6oScZrnB339GQ/S+40wGa51yplnwSbQFIfF
	V/yN5NKnoKB26d3y+SdmEC3qCnGmsPuhjixIvhuMnueeeHTrhdk3/PxLbU1ShJp0
	Q1SWxXNbbxBgqbWdUKG3Vx0MyynExgbrfHe2sfoY+jcmAfar5YQYOOHxWIIdWLQz
	deRv8Zsuc9P1JEF2BXqEcA95Ty+p76N6ei8CBSXwrSWUvKJY0jXtBXa66jx725Ie
	yea/kM52AHD4+MQrWKqjJcjifyyQQ4L6gDisigr5wBV92l1NTKziEOKTWD1zdJmQ
	gfm7S6Ctse48PbrErUtpvMMiqUcA2nFSa6QSAGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pX/hWRJhEHHTVptsOtnWbBzADUkQ3UP4O8wLf979Klk=:6Og+k5X9uQFKumX0R2LshIPMB4h54+f0qdsEd7ahj3c=;
X-ME-Sender: <xms:Bz0oa63bw4LK1Xkr5qNFXIwUE7PYcdjWq0-UAee3f0cjGvTXV043eQ>
    <xme:Bz0oa37KzAmUl7WIgvu_4VoZtWUHBV7GPHVuspGhDHObK0XrLoUQvM4rA2sixuVxD
    PdZqif9DKc6y8XUdlDbdNmnpcxrLRg3Tlj6kOlh01cL_vDdnoDuX4xH>
X-ME-Proxy-Cause: dmFkZTE1DgjTf9sXn15CGqV1vYDfz9okHVaBrRoDR3BREvgnypJi5K+MGz8Ej1/ftdL6j9
    VUI+enWJM0V+bgNOMQO9poBhVBboaHAIV2YGT9M2heOrQhXsC87HvH1h2zN39Zn4boANSv
    Eiu0D05RuDC4yS0QfHjsMIBQ/9fHELc29CJcdM0kJ8dZIqN39tLnWDZ957WxjZfwN8Zxrm
    /em+5e85B4oBPt7SfLdWYH3DUR6CrRyf6Ndt8N+Pq82FAwLc0UMMXRr8X9BAN6ZfbazEKL
    rBYBWspcwBxFKtNGaRnwOfRHMQT3Me81GY0K+WeHv/+cMR3UvBgSHzMpMun8sQeQ9Pkiq3
    ARa5czkxwb1hcOT6B6HSIYWtUg2YK9kG7BeaJhmF7KWtHqMAa6aC5cz9y3qExmqG0fsAuE
    el7HxZFkUvb3i4R5yOKqvQ0t+rkvf4kAdu/fE5+MHay/uY5xat/j6xuzA/FzxxqQmEIRB5
    HeXnssNwIKtwdDns/Zp/ZUttCyAAQenh1+e7U/KLbuUIpAAsZGgs4RojJfxHd2QgdE1ikQ
    s/f5Sk5T3sci7MSFQd9iMV5TGxBc3ubfaq24+McDkRhN52VHIdQtGxECAx/YGddfBY/Zzj
    aU0HeDXnAedXNm2b41tLfoQJLtovecw8Fdea+xVxpkuEWfHi2zMlw4ax0Htw
X-ME-Proxy: <xmx:Bz0oawezmDls7I5BDSeg_uH_uXGDB1_xS6wpqKGASlBs9Df1l3jtvg>
    <xmx:Bz0oawCScKzMuOVepPyaE-LsBDCDmYoeZZUMhKK4JRnGjI-d4ztpCQ>
    <xmx:Bz0oa79fW9TQ-8lddHqXcKJ7Sxhmuh38s8Art30aHKAjmIvWcWPxfQ>
    <xmx:Bz0oazKsl7d378sDbNTHmrZFJWDoBueP4McZXXUC0EaztUrx7Xe2xw>
    <xmx:Bz0oa3szcH_QM3ingpo5rWeURvZXt6RCC0V20prZpOLGI1iTAdNEVJ04>
Feedback-ID: iebe147d5:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 9276C18E006C; Sun, 20 Dec 2026 15:39:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 15:39:14 -0500
From: "Sterling Windmill" <sterling@ampx.net>
To: "Zygo Blaxell" <zblaxell@furryterror.org>
Cc: koraynilay <koray.fra@gmail.com>, "David Sterba" <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org
Message-Id: <c3fb4062-be7a-4fe5-96e3-fa6c6acc7d00@app.fastmail.com>
In-Reply-To: <avVZZ-u8kmaDyaSb@hungrycats.org>
References: <557fae4a-3c08-43cc-924c-89d1f0f3896d@app.fastmail.com>
 <DMQQG1D324U7.2945KG0ANDDJZ@gmail.com>
 <5225511a-c66f-40e5-b9d6-31ff572496da@app.fastmail.com>
 <DMQYN0GE281B.1PW8AIHGLUNDF@gmail.com>
 <bebe248b-8eb5-48f3-8dc7-ddaf8e4a09c4@app.fastmail.com>
 <DMRFBAXJM4OA.CV6LZNBPYR7J@gmail.com> <avVZZ-u8kmaDyaSb@hungrycats.org>
Subject: Re: [RFC] btrfs: forcing compression per inode via the compression property?
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Nov 12, 2026, Zygo Blaxell wrote:
> There is a symmetric gap to be filled here:  currently, there is no way
> for individual files to opt out of a compress-force mount.

Sorry for the slow reply.

This would cover my case from the other side: keep compress-force on
the filesystem for the backups, and opt the video files out so they
get large uncompressed extents. Whatever form this takes, I'd like
both directions to be possible.

> That said, I think compatibility is more important.
[...]
> Those constraints together prefer "zstd:3:force" and "zstd:3:noforce"
> over "force:zstd:3" and "noforce:zstd:3".

I agree, and that was my lean too. An old kernel that drops the force
still has a working compression setting, which seems like the right
way to fail.

> If the all-in-one-attribute-string path is taken, now is the time to
> lock down whether these strings have a fixed order, or if it's a set of
> strings that can be present or absent.

My preference would be a fixed order:

  algo[:level][:force|:noforce]

with the level optional, so "zstd:force" is valid but "force:zstd"
and "3:zstd" are not, and with unknown fields rejected by kernels
that understand the format. That keeps old kernels reading the
algorithm correctly and leaves room to add fields after force later.

> "none" rears its head here:  it uses an exact match, so "none:extension"
> is not currently accepted by kernels, and "none:noforce" would mean
> "use mount option compression" on an old kernel.  So that's a point in
> favor of a separate attribute.

That does look like the weak spot of the single string. From reading
props.c, a separate attribute has two costs worth weighing: every
file that uses it carries a second xattr item, which adds up on a
backup subvolume with a very large number of files, and
btrfs_inode_inherit_props() has only ever handled one property, so
its reservation path for a second one has never been exercised in
practice.

> The better option is to document that "force" combined with "none"
> just means the same thing as "noforce" combined with "none", so all
> combinations are valid.

Agreed, whichever form wins.

> It might be nice to refactor all of those, so one parser gives you
> a struct with compress type, level, and force, or gives a complete
> string with all of those written out.

That makes sense to me. koraynilay, that would touch your series too,
so it's probably your call, and David's, whether it goes into a v7 or
a follow-up.

On writing the patch: I'd rather wait until the format is settled,
since the parsing and the round trip through extract() and
btrfs_fileattr_set() are most of it. David, a preference between a
single string and a separate attribute would help before anyone
writes code.

Thanks,
Sterling
