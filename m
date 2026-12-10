Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912809;
	b=ci6dkUipJvGb3YrGk6gqxHZbdtV1nRjxXCPBARd2PtEXXi0oAMwUBQ/l4QLMzpB9ugt6
	 F3dMP9w375M+oNdXrznU09fsgHGREgoV8eI0PxCU9FEfIRbNgePA4CPj1MJkx2uRFY2Kb
	 47xTE2toD8CdLIW7GQP9XQTCFb2NnceJaerGRr5oXfULTqQCJk9Cxc/+59Hr9YF4FwSSO
	 K1BX7FuQjoSU6QGE9u9kNbDH99K/Y9oVssJZXue7qV7Q4+ZwI/p3kp9qlr87MyvMrO9a0
	 SwFdOpvt+tvjny6eH5l3Q8C7Sml9vaukYVA+xN2mHKX+2lWkv9RvLvgmMWFVPC5p17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912809;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pdfLAVvUElXJBks5pHJYj7iBhHUT+OltpLjfnZvcrzw=;
	b=edNJl0muDDF9C10yZoiIyLPLI89hyK2UtOEpzEzHN5cSp5SuIkZlLKaKyN9iSaqRGjC8
	 leiHXT0BLv+TGCjrZlAlfKN0heb2LjC/Y+hVaGV2NONFrAlQhIOOqqHZ3cA7VeZCPMnsG
	 dSLAGpN9bvjQIn+KhbpJD2RcQfQZeykon7liATqkrLOWLjQXZ+dhTA7HDxxTgBBFbbKVr
	 GR1mO9mJ+v2Tir+qJ7zNsVsEYDFM5IU1wO4SNjIhQh84OSVZAegrmiMZutI1nSn2nmV3V
	 14kANnar8dB7ZnP7MLM2/93fC5L+aKYAFhd6qBswR7xmPH0RP5TYEGsMWjMpx5zLjHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiQ2BERJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D9D606A31D;
	Thu, 10 Dec 2026 14:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiQ2BERJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E4A1F00936;
	Thu, 10 Dec 2026 14:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912809;
	bh=pdfLAVvUElXJBks5pHJYj7iBhHUT+OltpLjfnZvcrzw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eiQ2BERJ8Xb+c4XKjTh7Mtfb8tdGts/EEFIDKANs9a2YWw9LAfI1Ufj68ORMjeda8
	 RooYDRzltkccgz5GnQHxGTzpywp+Ek+lDTC3IGN2cyDE4t+2Tsim3yQcA3UrmKHt73
	 v2SFrqIL/98qrYvaTnKP4r+rmZkFuOaN10Lx2r+wIbNdHObebjneBi2xuVJP9Vhk2/
	 hKyakbbcb5E+knmf2SmbMR2UyCmVKBUplxoxyM0EiyP/fCXYXHW4/Q/x589Isqqisj
	 JMVyBR4ykMbT4PAsVAM5yPYaJadRFA7gg+I24uvbnFAhZtA3x8LgPTUVQhVX//RltP
	 XlnEgw6R3CvIQ==
Date: Thu, 10 Dec 2026 15:26:41 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andy Lutomirski <luto@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	"Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Singh KP <kpsingh@kernel.org>, 
	Casey Schaufler <casey@schaufler-ca.com>, Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, Linux API <linux-api@vger.kernel.org>, 
	containers@lists.linux.dev, keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
Message-ID: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
 <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
 <CALCETrWV++G_o_NaThrMM7e4AQ4cduBC3bRuiCHpm3MgReW1Wg@mail.gmail.com>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CALCETrWV++G_o_NaThrMM7e4AQ4cduBC3bRuiCHpm3MgReW1Wg@mail.gmail.com>

On Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
> I'm thinking that this isn't a problem (except with LSMs, and I have
> that covered).  So I actually suggest relaxing the rule so that
> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
> allowed, mostly for consistency.  (I'm less comfortable with it
> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
> least the way I've structured it.)
> 
> What do you think?

Yeah, that sounds totally fine. The caller owns the new user namespace.
Which means they have CAP_KILL over everything. So they can already
kill(2) whatever autokill would kill.

And the child can't circumvent this by exec'ing something setuid.
bprm_fill_uid() ignores s*id bits when the file's owner isn't mapped and
an unprivileged caller can't map host root. And fscaps only grant
capabilities in the child's user namespace.

-- 
